From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 9.0.6 -> 10.0.0
Date: Sat, 22 Aug 2026 15:39:45 +0000
Message-ID: <555429.rc3836381139@nixpkgs.nixlore.dev>
In-Reply-To: <555429.patch.d97ccc589f5f@nixpkgs.nixlore.dev>
References: <555429@nixpkgs.nixlore.dev> <555429.patch.d97ccc589f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555429#discussion_r3836381139
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -30,21 +32,21 @@ let
> [...]
>    };
>  
>    pdf-js = buildNpmPackage {
>      pname = "zotero-pdf-js";
>      inherit version nodejs;
> -    src = "${src}/pdf-worker/pdf.js";
> -    npmDepsHash = "sha256-KeYAY6EWBZVd3QucDEDtI6lwtTahCEFBFf2Ebib9HKg=";
> +    src = "${src}/reader/pdfjs/pdf.js";

This PDF.js checkout is also copied into `document-worker` below, but the reader pins `zotero/pdf.js` at `f57fc80`, while Zotero 10's document-worker pins the newer `553a34b` revision. The intervening document-worker changes add `Module.getPageCharsObjects()`, which `document-worker/src/pdf/structure/structure.js` calls; the reader revision does not provide that method, so structured-document extraction will fail at runtime. Please build the reader and document-worker PDF.js revisions separately and inject each into its corresponding submodule rather than sharing this derivation.
