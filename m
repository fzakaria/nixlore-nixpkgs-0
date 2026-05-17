From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: add optional runtime tool dependencies
Date: Sun, 17 May 2026 19:48:40 +0000
Message-ID: <521332.rc3255380340@nixpkgs.nixlore.dev>
In-Reply-To: <521332.patch.bc3ad25c5c64@nixpkgs.nixlore.dev>
References: <521332@nixpkgs.nixlore.dev> <521332.patch.bc3ad25c5c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521332#discussion_r3255380340
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -18,6 +27,14 @@
>    writableTmpDirAsHomeHook,
>    writeDarwinBundle,
>    xcbuild,
> +  enableAzureDevOps ? false,

Move runtime deps here to separate from t3code deps like:

enableAzureDevOps ? false,
azure-cli,
azure-cli-extensions,
enableBitbucket ? false,
...
