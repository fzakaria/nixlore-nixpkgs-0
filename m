From: "Stennsen" <Stennsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Wed, 08 Jul 2026 22:45:47 +0000
Message-ID: <482695.rc3547703410@nixpkgs.nixlore.dev>
In-Reply-To: <482695.rc2722964589@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.rc2722964589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r3547703410
X-GitHub-Login: Stennsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/pinnacle --prefix PATH ":" ${
> +      lib.makeBinPath [
> +        rustc
> +        cargo
> +        finalAttrs.passthru.luaEnv
> +        xwayland

I am currently configuring pinnacle for myself and noticed it being in the upstream flake and in this PR. Despite being recommended to use `cargo` as a default, maybe not including it in the package would be a better idea, since Lua is also shipped by default and is the default cli/repl to interact with pinnacle. This way users of this could probably still decide, how they would ship their own binary.

(Tell me if this is something to discuss in the upstream issue about nix packaging)
