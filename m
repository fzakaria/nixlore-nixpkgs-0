From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j: bump to java 25 & add update script
Date: Wed, 30 Sep 2026 06:29:38 +0000
Message-ID: <566103.rc4141457329@nixpkgs.nixlore.dev>
In-Reply-To: <566103.patch.cf164e2b68ed@nixpkgs.nixlore.dev>
References: <566103@nixpkgs.nixlore.dev> <566103.patch.cf164e2b68ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566103#discussion_r4141457329
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
> @@ -50,7 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
>      $out/bin/neo4j-admin dbms set-initial-password neo4jadmin
>    '';
>  
> -  passthru.tests.nixos = nixosTests.neo4j;
> +  passthru = {
> +    tests.nixos = nixosTests.neo4j;
> +    updateScript = ./update.sh;
> +  };

```suggestion
  passthru = {                                                                                                                                                                                                                              
    tests.nixos = nixosTests.neo4j;                                                                                                                                                                                                         
    updateScript = gitUpdater {                                                                                                                                                                                                             
      url = "https://github.com/neo4j/neo4j.git";                                                                                                                                                                                           
      allowedVersions = "^[0-9]{4}\\.[0-9]{2}\\.[0-9]+$";                                                                                                                                                                                   
    };                                                                                                                                                                                                                                      
  }; 
```
