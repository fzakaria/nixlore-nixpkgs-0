From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Fri, 07 Aug 2026 14:41:38 +0000
Message-ID: <471079.c5218453902@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-5218453902
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point, I don't think we should blindly copy patterns from the R wrapper. Like I said, the existing R/rWrapper distinction is sort of confusing and I wouldn't want to double down on it without understanding why. Maybe we could ping some of the R maintainers about it.

Totally agreed.

> The snippet I gave above shows how to add R packages, does that help? I don't use Zed but if you can provide some more details about how you're trying to set it up, I can take a look.

Your work is very interesting, I'll take a look when I'm more free after this period of time.

Currently, this wrapper init the kernal spec file inside the wrapper store, then I can add that path to session variable called `JUPYTER_PATH` which [provide extra directories for the data search path for Jupyter client](https://docs.jupyter.org/en/stable/use/jupyter-directories.html#data-files), to discover additional [kernelspecs](https://jupyter-client.readthedocs.io/en/latest/kernels.html#kernelspecs) and notebook extensions. Originally Ark have `init` command to install kernelspec on user home directory which is a default path, auto discovered by any Jupyter client including Zed. But it embeds nix store path to the binary which changes on every version, thus running init every time we update the package is not great. So creating kernelspec in store (of wrapper), and reference that in `JUPYTER_PATH` of Nix configuration file, will allow any Jupyter client to read this env and discover Ark. This is pretty convenient, at least to me.
