From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*-oss: updater: handle error on unreleased source versions
Date: Wed, 18 Feb 2026 16:15:15 +0000
Message-ID: <485078.rc2823195160@nixpkgs.nixlore.dev>
In-Reply-To: <485078.rc2819124912@nixpkgs.nixlore.dev>
References: <485078@nixpkgs.nixlore.dev> <485078.rc2819124912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485078#discussion_r2823195160
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
> @@ -151,8 +152,17 @@ def maven_out_path(jb_root: Path, name: str) -> Path:
> [...]
> +    except CalledProcessError:
> +        print(
> +            f"[!] Unable to fetch sources for version {info.version}. "
> +            f"This probably means, that JetBrains has not published a source release yet for this version. "
> +            f"Check: https://github.com/JetBrains/intellij-community/releases and https://github.com/JetBrains/android/tags"
> +        )
> +        print(f"[!] Skipping update of {ide.name}.")
> +        return

> I currently output all messages to stdout, and decided to keep this the same here, for consistency. Fatal errors are printed to stderr by Python.
> I don't really have too much of an opinion on stdout vs. stderr in cases like these, since all this script does it output status messages, I'd be fine with changing it, but then I would also change it for the few other error cases. Is there a benefit in doing that?

Generally, best practice is to write normal output to stdout while errors (warnings etc) go to stderr. This allows end users to redirect or suppress these separately.

If this is consistent with what you do elsewhere, that's fine. Maybe a future cleanup could go through and decide which output should go to stderr.

> Regarding the failure state: Right now the script is set-up in a way where you can also run it to update all possible IDEs. I want it to continue, even if one of the IDEs fails. I could however at least make it so, that if any of them error it exits with error code 1 at the end, does that sound good?


I think this depends on how you expect to use the tool. If an update fails is that an important error that users should notice? Should it prevent `&&` from executing a chained command? Or is it fine for these to be logged and only noticed if you scroll back through the output?

---

I don't think any of this is necessarily blocking. I just wanted to better understand the goal and the intended usage, as it felt odd to _quietly_ log potentially important errors.
