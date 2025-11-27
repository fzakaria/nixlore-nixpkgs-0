From: "maresb" <maresb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: simplify as a wrapper over mamba-cpp
Date: Thu, 27 Nov 2025 12:45:58 +0000
Message-ID: <460788.c3585678996@nixpkgs.nixlore.dev>
In-Reply-To: <460788@nixpkgs.nixlore.dev>
References: <460788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460788#issuecomment-3585678996
X-GitHub-Login: maresb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, great catch @truh! I'm new here, so your detailed instructions for how to reproduce this were very educational. I confirm, and I understand what the problem is, but not yet how to solve it.

For context, micromamba can't run as an ordinary process because `micromamba activate` modifies the user's shell. Specifically, under ordinary circumstances, shell commands run in a subprocess, and everything like environment variables is scoped to that subprocess, giving the parent shell protection and isolation. The `micromamba activate` command is a hack where you clobber the `micromamba` executable resolution by introducing a Bash function of the same name. This function usually acts as a pass-through to the executable, but it monitors for the `activate` subcommand and in that case it calls `micromamba` for commands to exec in the current shell.

The process of setting up this Bash function is called "initialization" in micromamba parlance. The text of the initialization script is available via the command `micromamba shell hook --shell bash`. Running `micromamba init` modifies your `~/.bashrc` to set up this Bash function for future shells, while the `eval "$(micromamba shell hook --shell bash)"` sets up the wrapper for the current shell.

Inspecting the init script by looking at the output of `micromamba shell hook --shell bash`, we see the following snippet:

```bash
# We need to define a function with the same name as the executable to be called by the user.
# There is no way to register it dynamically without relying on hacks or eval.
__exe_name="$(basename "/nix/store/9rr5f795by37z3q33jayq0nwglbjkjji-mamba-cpp-2.3.3/bin/mamba")"
__exe_name="${__exe_name%.*}"

case "${__exe_name}" in
    micromamba)
        micromamba() {
            __mamba_wrap "$@"
        }
        ;;
    mamba)
        mamba() {
            __mamba_wrap "$@"
        }
        ;;
    *)
        echo "Error unknown MAMBA_EXE: \"/nix/store/9rr5f795by37z3q33jayq0nwglbjkjji-mamba-cpp-2.3.3/bin/mamba\", filename must be mamba or micromamba" 1>&2
        ;;
esac
```

This detects whether the Bash function should be `mamba` or `micromamba` based on the basename of the resolved symlink, which in this case is `mamba`. Thus `mamba activate` will work, but unfortunately `micromamba` will not. As for why we're seeing the resolved name from `micromamba init`, that seems to come down to `fs::read_symlink("/proc/self/exe")` [here](https://github.com/mamba-org/mamba/blob/c6418117fe7e75175528a8188153324e79941c12/libmamba/src/core/util_os.cpp#L105).

I don't have any clever ideas for how to make a symlink work.

**Given that the executable is only 2MB, wouldn't copying instead of a symlink be acceptable?**
