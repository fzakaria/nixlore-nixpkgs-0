From: "sybereal" <sybereal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark-qt: Qt version 6.10.0 requires CMAKE_OSX_DEPLOYMENT_TARGET (11.3) >= 12.0
Date: Mon, 03 Nov 2025 17:11:54 +0000
Message-ID: <458008.c3481620822@nixpkgs.nixlore.dev>
In-Reply-To: <458008@nixpkgs.nixlore.dev>
References: <458008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458008#issuecomment-3481620822
X-GitHub-Login: sybereal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the correct minimum requirements are set for Qt 6 itself:
https://github.com/NixOS/nixpkgs/blob/dd3b146a41f260282b864822f32fce3559fac13d/pkgs/development/libraries/qt-6/default.nix#L36-L42

However, for reasons I do not fully understand as I'm not a Nix expert, this is not automatically propagated to packages that consume Qt 6, such as Wireshark. Maybe it needs to go into `propagatedBuildInputs` rather than plain `buildInputs`?
https://github.com/NixOS/nixpkgs/blob/dd3b146a41f260282b864822f32fce3559fac13d/pkgs/development/libraries/qt-6/qtModule.nix#L26-L27

In any case, I attempted to solve this locally via an overlay to pass the same configuration to Wireshark directly:

```nix
final: prev:
{
  wireshark = prev.wireshark.overrideAttrs (prevAttrs: {
    buildInputs =
      prevAttrs.buildInputs or [ ]
      ++ final.lib.optionals final.stdenv.hostPlatform.isDarwin [
        final.apple-sdk_15
        (final.darwinMinVersionHook "12.0")
      ];
  });
}
```

This unfortunately then ran into a different error here:
https://github.com/NixOS/nixpkgs/blob/c27eab6a2083488414ec0912a887f11118551d85/pkgs/applications/networking/sniffers/wireshark/default.nix#L213

```
cp: cannot stat '/nix/store/h8yvjx9f7476ni3vqwbyrf1cdfnfpy2y-wireshark-qt-4.6.0/lib/wireshark/extcap': No such file or directory
```

Haven't had the time to continue debugging further, unfortunately.
