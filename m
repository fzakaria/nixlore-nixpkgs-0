From: "cyrusknopf" <cyrusknopf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turingdb: init at 1.20
Date: Fri, 13 Feb 2026 10:25:19 +0000
Message-ID: <485369.rc2803477075@nixpkgs.nixlore.dev>
In-Reply-To: <485369.patch.161fd2981ceb@nixpkgs.nixlore.dev>
References: <485369@nixpkgs.nixlore.dev> <485369.patch.161fd2981ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485369#discussion_r2803477075
X-GitHub-Login: cyrusknopf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix

We no longer use boost or aws-sdk. Also we build all all of: bison, flex, curl, faiss, openblas, openssl, zlib from source in the build steps. I suggest the only build inputs should be

```suggestion
  nativeBuildInputs = [
   cmake
   git-lfs
   gnum4
   gnutar
  ];

  buildInputs = [ ]
  ++ lib.optionals turingstdenv.isDarwin [ llvmPackages_20.openmp ];
```

To build all the above from source, we use the top-level `./dependencies.sh` script. I think the only extra requirement is tar. I'm not sure what build stage would be best to call the dependencies script, what do you think?
