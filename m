From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Sun, 22 Mar 2026 16:43:48 +0000
Message-ID: <498935.rc2971751203@nixpkgs.nixlore.dev>
In-Reply-To: <498935.rc2930479131@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev> <498935.rc2930479131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#discussion_r2971751203
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -142,6 +143,9 @@ rec {
>              // derivationArgs.meta or { };
>            passthru = passthru // derivationArgs.passthru or { };
>          }
> +        // optionalAttrs (!__structuredAttrs) {
> +          passAsFile = [ "text" ] ++ derivationArgs.passAsFile;
> +        }

I think you were right about your other command and thus we don't need this.
