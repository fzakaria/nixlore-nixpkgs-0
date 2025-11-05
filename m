From: "sybereal" <sybereal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark-qt: Qt version 6.10.0 requires CMAKE_OSX_DEPLOYMENT_TARGET (11.3) >= 12.0
Date: Wed, 05 Nov 2025 13:25:15 +0000
Message-ID: <458008.c3491212546@nixpkgs.nixlore.dev>
In-Reply-To: <458008@nixpkgs.nixlore.dev>
References: <458008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458008#issuecomment-3491212546
X-GitHub-Login: sybereal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked at Wireshark's Git history, and it seems that this is an unrelated change that was missed in the upgrade from v4.4 to v4.6. Specifically, extcap binaries are now installed to libexec instead of lib:
https://gitlab.com/wireshark/wireshark/-/commit/f1d9ac907a909c9b8f6c7ac628f3cd5f1f5c219a

Updated overlay:

```nix
final: prev:
{
  wireshark = prev.wireshark.overrideAttrs (
    prevAttrs:
    let
      fixExtcapDir = builtins.replaceStrings [ "lib/wireshark/extcap" ] [ "libexec/wireshark/extcap" ];
    in
    {
      # Wireshark depends on Qt 6, which requires an SDK >= 12 on macOS
      # This is specified on Qt 6 itself, but not correctly propagated
      buildInputs =
        prevAttrs.buildInputs or [ ]
        ++ final.lib.optionals final.stdenv.hostPlatform.isDarwin [
          final.apple-sdk_15
          (final.darwinMinVersionHook "12.0")
        ];

      postInstall = fixExtcapDir prevAttrs.postInstall or "";
      postFixup = fixExtcapDir prevAttrs.postFixup or "";
    }
  );
}
```

I will try to PR these fixes later or in the coming days, depending on how much work the process as a first-time contributor is going to be.
