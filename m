From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sat, 02 May 2026 22:13:43 +0000
Message-ID: <482821.rc3177297214@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3177297214
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -88,6 +135,25 @@ let
> [...]
> +    if signatureHash != "" then
> +      fetchurl {
> +        url = "${baseUrl}/Microsoft.VisualStudio.Services.VsixSignature${archurl}";
> +        name = "${publisher}-${name}.sigzip";
> +        hash = signatureHash;
> +      }
> +    else
> +      null;

This seems extremely similar to the existing `mktplcExtRefToFetchArgs` impl. Maybe a future refactor could share common code and return either a extension _or_ signature depending on inputs? Or even return _both_ FODs in a tuple attrset. Or return the extension FOD with its signature FOD as a passthru.

I'd personally consolidate something like:
```nix
{
  publisher,
  name,
  version,
  arch ? "",
  sha256 ? "",
  hash ? "",
  signatureHash ? "",
}@mktplcExtRef:
let
  archurl = (if arch == "" then "" else "?targetPlatform=${arch}");
  baseUrl = "https://${publisher}.gallery.vsassets.io/_apis/public/gallery/publisher/${publisher}/extension/${name}/${version}/assetbyname";
in
fetchurl {
  # VSIX package fetch arguments (for fetchurl)
  url = "${baseUrl}/Microsoft.VisualStudio.Services.VSIXPackage${archurl}";
  inherit sha256 hash;
  # The `*.vsix` file is in the end a simple zip file. Force it using .vsix extension
  # so that existing `unpackVsixSetupHook` hooks takes care of the unpacking.
  name = "${publisher}-${name}.vsix";

  passthru = {
    ${if signatureHash == "" then null else "signature"} = fetchurl {
      url = "${baseUrl}/Microsoft.VisualStudio.Services.VsixSignature${archurl}";
      name = "${publisher}-${name}.sigzip";
      hash = signatureHash;
    };
  };
}
```

Removing the overly-abstracted `mktplcExtRefToFetchArgs.nix` file unless it is actually used by several places.
