From: "ValdemarGr" <ValdemarGr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metals: doesn't use coursier wrapper for -J parsing
Date: Fri, 30 Jan 2026 10:19:41 +0000
Message-ID: <485281.c3822961470@nixpkgs.nixlore.dev>
In-Reply-To: <485281@nixpkgs.nixlore.dev>
References: <485281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485281#issuecomment-3822961470
X-GitHub-Login: ValdemarGr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this derivation to fix the issue:
```nix
  metals-version = "1.6.5";
  metals-pkg = pkgs.stdenv.mkDerivation (finalAttrs: {
    name = "metals";
    version = metals-version;

    deps = pkgs.stdenv.mkDerivation {
      name = "metals-deps";
      version = metals-version;
      buildCommand = ''
        export COURSIER_CACHE=$(pwd)
        mkdir -p $out/bin
        ${pkgs.coursier}/bin/cs bootstrap org.scalameta:metals_2.13:${metals-version} \
          -r bintray:scalacenter/releases \
          -r sonatype:snapshots \
          --repository "https://central.sonatype.com/repository/maven-snapshots" \
          --standalone \
          -o $out/bin/metals-launcher
      '';
      outputHashMode = "recursive";
      outputHashAlgo = "sha256";
      outputHash = "sha256-XQFoPMhj2demLM1WWBaxNt/rPE14DgYZOhx+5ue6XP0=";
    };

    nativeBuildInputs = [ pkgs.makeWrapper ];
    buildInputs = [ finalAttrs.deps ];
    dontUnpack = true;
    extraJavaOpts = 
      "-XX:+UseG1GC" +
      "-XX:+UseStringDeduplication" +
      "-Xss4m" +
      "-Xms100m";

    installPhase = ''
      mkdir -p $out/bin

      makeWrapper ${finalAttrs.deps}/bin/metals-launcher $out/bin/metals \
        --set JAVA_HOME ${pkgs.jre} --add-flags ${finalAttrs.extraJavaOpts}
    '';
  });
```
