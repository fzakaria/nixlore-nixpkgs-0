From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Tue, 06 Jan 2026 20:41:42 +0000
Message-ID: <475183.rc2666231911@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.340274bddbcf@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.340274bddbcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2666231911
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/darwin.nix b/pkgs/applications/editors/jetbrains/builder/darwin.nix
> @@ -1,3 +1,8 @@
> +# Darwin-specific base builder.
> +# TODO:
> +#   This actually just ignores a lot of options passed to it... (e.g. buildInputs)
> +#   - not entirely sure how this hasn't caused big problems yet.

I agree, this seems entirely broken. Maybe no one is using the Nixpkgs jetbrains packages on darwin?

Maybe the binary packages get away with missing buildInputs because the dependencies happen to be available impurely on the system?

I'm not really familiar with darwin so I'm just guessing.

Either way, using the `}@args: mkDerivation (removeAttrs args excludeAttrs // {` pattern,[^1] or switching to `extendMkDerivation` (which does that under the hood), will resolve this.

[^1]: As per https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655305961
