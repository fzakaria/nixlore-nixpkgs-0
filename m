From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sat, 13 Jun 2026 06:08:41 +0000
Message-ID: <531249.rc3407524663@nixpkgs.nixlore.dev>
In-Reply-To: <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev> <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#discussion_r3407524663
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -105,20 +124,34 @@ let
>          ];
>          sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];

With macOS now using a `.dmg` (and bundling a native `.app`), `sourceProvenance` as `[ binaryBytecode ]` is no longer accurate for all supported platforms. Update this metadata to include native binary provenance as well (e.g., add `binaryNativeCode`), since `meta` is not platform-conditional here.
