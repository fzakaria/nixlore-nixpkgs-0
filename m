From: "filiptronicek" <filiptronicek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Tue, 09 Jun 2026 19:12:42 +0000
Message-ID: <529948.rc3383197250@nixpkgs.nixlore.dev>
In-Reply-To: <529948.rc3383126867@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev> <529948.rc3383126867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948#discussion_r3383197250
X-GitHub-Login: filiptronicek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ona-cli/package.nix b/pkgs/by-name/on/ona-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 $src $out/bin/ona
> +
> +    runHook postInstall
> +  '';
> +

Hey @RossSmyth and thanks for the review.

What I ran locally on `aarch64-darwin` is the following, hopefully confirming the derivation to at least be working:
```
$ out=$(nix-build -A ona-cli --no-out-link) && $out/bin/ona version --dont-check-latest

Version:  20260522.11804.0
Commit:   4bdc2af25eb1dd3cff2124ee4f8d7b76c6adadd9
Built at: 2026-05-22T18:04:19Z
Latest:   <not available>
```
I'd be curious if you have any suggestions for indeed making this more "idiomatic", or if you have any good examples to follow regarding derivations for prebuilt binaries.
