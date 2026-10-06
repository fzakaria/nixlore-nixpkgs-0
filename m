From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle_9: add riscv64-linux support
Date: Tue, 06 Oct 2026 10:34:57 +0000
Message-ID: <570825.c6014427869@nixpkgs.nixlore.dev>
In-Reply-To: <570825@nixpkgs.nixlore.dev>
References: <570825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570825#issuecomment-6014427869
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

This is shell have write for help to find version & native hash.
```
{
  pkgs ? import <nixpkgs> { },
}:

let
  gradle-native-platform-version = pkgs.writeShellScriptBin "gradle-native-platform-version" ''
    ${pkgs.python3}/bin/python3 - "$1" <<'EOF'
    import sys, urllib.request, zipfile, io
    url = f"https://services.gradle.org/distributions/gradle-{sys.argv[1]}-bin.zip"
    size = int(urllib.request.urlopen(urllib.request.Request(url, method="HEAD")).headers["Content-Length"])
    tail = urllib.request.urlopen(urllib.request.Request(url, headers={"Range": f"bytes={size-300000}-"})).read()
    buf = io.BytesIO(b"\0" * (size - len(tail)) + tail)
    print(*[n for n in zipfile.ZipFile(buf).namelist() if "native-platform-0" in n], sep="\n")
    EOF
  '';

  gradle-native-version-hash = pkgs.writeShellScriptBin "gradle-native-version-hash" ''
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT
    ${pkgs.curl}/bin/curl -sfL -o "$tmp/np.jar" \
      "https://repo.gradle.org/gradle/libs-releases/net/rubygrapefruit/native-platform/$1/native-platform-$1.jar"
    ${pkgs.unzip}/bin/unzip -p "$tmp/np.jar" net/rubygrapefruit/platform/internal/jni/NativeVersion.class \
      | ${pkgs.binutils}/bin/strings | ${pkgs.gnugrep}/bin/grep -oE '[0-9a-f]{64}'
  '';
in
pkgs.mkShell {
  buildInputs = with pkgs; [
    nix-prefetch-git
    gradle-native-platform-version
    gradle-native-version-hash
  ];

  shellHook = ''
    echo "gradle-native-platform-version 9.8.0"
    echo "gradle-native-version-hash 0.22-milestone-29"
  '';
}
```
Best Regards
