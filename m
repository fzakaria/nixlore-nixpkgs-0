From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-mcp: init at 5.1.0
Date: Sat, 30 May 2026 11:24:58 +0000
Message-ID: <503500.rc3328646873@nixpkgs.nixlore.dev>
In-Reply-To: <503500.patch.46ccbef7b14a@nixpkgs.nixlore.dev>
References: <503500@nixpkgs.nixlore.dev> <503500.patch.46ccbef7b14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503500#discussion_r3328646873
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  fetchFromGitHub,
> +  ghidra,
> +  lib,
> +}:
> +
> +ghidra.buildGhidraExtension (finalAttrs: {

Upstream also ships a headless Java server (`com.xebyte.headless.GhidraMCPHeadlessServer`) and `bridge_mcp_ghidra.py`, which are the pieces agent MCP clients want to run without opening Ghidra manually

You should add a sibling package (or at least passthru derivations) for the headless server and bridge

```nix
server = maven.buildMavenPackage {
  mvnJdk = jdk21;
  mvnParameters = lib.escapeShellArgs [ "-Pheadless" ];
  mvnDepsParameters = mvnParameters;
  buildOffline = true;
  strictDeps = true;
  # install required Ghidra jars into the local Maven repo during deps/build
};

httpd = runCommand "ghidra-mcp-httpd" { nativeBuildInputs = [ makeWrapper ]; } ''
  makeWrapper ${lib.getExe' jdk21 "java"} $out/bin/ghidra-mcp-httpd \
    --set GHIDRA_HOME ${ghidra}/lib/ghidra \
    --set-default GHIDRA_MCP_BIND 127.0.0.1 \
    --set-default GHIDRA_MCP_PORT 8089
'';

bridge = runCommand "ghidra-mcp-bridge" { nativeBuildInputs = [ makeWrapper ]; } ''
  makeWrapper ${lib.getExe' (python3.withPackages (ps: [ ps.mcp ps.requests ])) "python"} \
    $out/bin/ghidra-mcp-bridge \
    --add-flags ${src}/bridge_mcp_ghidra.py
'';
```
