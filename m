From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-mcp: init at 5.1.0
Date: Sat, 30 May 2026 11:25:11 +0000
Message-ID: <503500.rc3328647496@nixpkgs.nixlore.dev>
In-Reply-To: <503500.patch.46ccbef7b14a@nixpkgs.nixlore.dev>
References: <503500@nixpkgs.nixlore.dev> <503500.patch.46ccbef7b14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503500#discussion_r3328647496
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "5.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bethington";
> +    repo = "ghidra-mcp";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-L1NldAplskN/3pR0juHNLBcWB39TdhvQ0U82cAL7d18=";
> +  };

For the headless server, we should build against the `ghidra` package from nixpkgs instead of the Ghidra version hardcoded in upstream's `pom.xml`

e.g:
```nix
postPatch = ''
  substituteInPlace pom.xml \
    --replace-fail "<ghidra.version>12.1</ghidra.version>" \
                   "<ghidra.version>${ghidra.version}</ghidra.version>"
'';

installGhidraMavenDeps = repo: ''
  mkdir -p "${repo}"
  mvn install:install-file \
    -Dmaven.repo.local="${repo}" \
    -Dfile="${ghidra}/lib/ghidra/Ghidra/Features/Base/lib/Base.jar" \
    -DgroupId=ghidra \
    -DartifactId=Base \
    -Dversion="${ghidra.version}" \
    -Dpackaging=jar \
    -DgeneratePom=true
  # repeat for the other Ghidra jars used by ghidra-mcp
'';

mvnFetchExtraArgs.preBuild = installGhidraMavenDeps "$out/.m2";
afterDepsSetup = installGhidraMavenDeps "$mvnDeps/.m2";
```
