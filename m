From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Wed, 04 Mar 2026 14:42:50 +0000
Message-ID: <491888.rc2884188016@nixpkgs.nixlore.dev>
In-Reply-To: <491888.rc2883747947@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev> <491888.rc2883747947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#discussion_r2884188016
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  # The original codegen.dart hardcodes flutter calls inside, so the patch basically rewrites the codegen script forcing nix.
> +  patches = [
> +    ./fix-hardcoded-flutter-cmd.patch
> +  ];
> +
> +  flutterBuildFlags = [
> +    "--release"

According to `flutter build linux --help` indeed.
However this is what the upstream wrote in their build script:
```dart
  var process = Process.runSync(
    "flutter",
    [
      "build",
      flutterPlatform,
      "--build-name=$buildVersion",
      "--release",
      "--dart-define",
      "BUILD_MODE=release",
      "--dart-define",
...
```

Personally I think this won't hurt since it's just a flag.
