From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Wed, 27 Aug 2025 15:24:03 +0000
Message-ID: <436766.rc2304337156@nixpkgs.nixlore.dev>
In-Reply-To: <436766.patch.799301ce9639@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.patch.799301ce9639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2304337156
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lucide/package.nix b/pkgs/by-name/lu/lucide/package.nix

Here's a shorter and IMO more concise derivation:

```nix
{ lib, fetchurl }:

fetchurl rec {
  pname = "lucide";
  version = "0.541.0";

  url = "https://unpkg.com/lucide-static@${version}/font/Lucide.ttf";
  hash = "sha256-b6zAx9b89oYS1Vrm7XR8Uu0M6unmTfC3o9Q2ZAuCrjo=";

  downloadToTemp = true;
  recursiveHash = true;

  postFetch = ''
    mkdir -p $out/share/fonts/truetype
    cp -a $downloadedFile $out/share/fonts/truetype/Lucide.ttf
  '';

  meta = {
    homepage = "https://lucide.dev/";
    description = "Open-source icon library that provides 1000+ icons";
    downloadPage = url;
    platforms = lib.platforms.all;
    license = lib.licenses.isc;
    maintainers = [ lib.maintainers.janTatesa ];
    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
  };
}
```
