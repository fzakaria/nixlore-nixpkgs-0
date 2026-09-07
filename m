From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Mon, 07 Sep 2026 22:07:29 +0000
Message-ID: <557896.rc3952820721@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3952820721
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-driver/patches/0003-Search-PATH-for-subcommands.patch b/pkgs/development/compilers/swift/by-name/sw/swift-driver/patches/0003-Search-PATH-for-subcommands.patch
> @@ -0,0 +1,57 @@
> [...]
> + import var TSCBasic.localFileSystem
> +@@ -121,14 +123,21 @@ do {
> +   if case .subcommand(let subcommand) = mode {
> +     // We are running as a subcommand, try to find the subcommand adjacent to the executable we are running as.
> +     // If we didn't find the tool there, let the OS search for it.
> +-    let subcommandPath: AbsolutePath?
> +-    if let executablePath = Process.findExecutable(CommandLine.arguments[0]) {
> ++    let executablePath = try Process.findExecutable(subcommand).map {

Found another bug:

```
runCommand "swift-test-subcommand" { } ''
  ${swift}/bin/swift help > "$out"
''
```

fails with:

```
error: unknown or missing subcommand 'swift-help'
```

I think there's a bug here: it looks for the subcommand in PATH, but `${swift}/bin` is not necessarily in the PATH.
