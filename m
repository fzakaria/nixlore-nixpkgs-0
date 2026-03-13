From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Fri, 13 Mar 2026 10:58:39 +0000
Message-ID: <498935.rc2930479131@nixpkgs.nixlore.dev>
In-Reply-To: <498935.patch.3f8bb455ddcc@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev> <498935.patch.3f8bb455ddcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#discussion_r2930479131
X-GitHub-Login: doronbehar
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

This diff seems like a generalization that TBH I don't understand immediately.
