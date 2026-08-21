From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Fri, 21 Aug 2026 13:36:02 +0000
Message-ID: <461073.rc3830613577@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3830613577
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp514-journal/package.nix b/pkgs/by-name/ud/udp514-journal/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installTargets = [
> +    "install-bin"
> +    "install-doc"
> +  ];
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +

Would be good to have the test available in `passthru.tests` as well.

```suggestion
  discount,
  nixosTests,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "udp514-journal";
  version = "0.3.0";

  src = fetchFromGitHub {
    owner = "eworm-de";
    repo = "udp514-journal";
    tag = finalAttrs.version;
    hash = "sha256-ufxxeW2G6C/DEzVgVVrQjUsI4tDvaqi5VrXZIr2Eh7Y=";
  };

  buildInputs = [
    systemdLibs
  ];
  nativeBuildInputs = [
    pkg-config
    discount
  ];

  # brute-force patching - remove /usr/ from install paths
  postPatch = ''
    substituteInPlace Makefile --replace-fail "$(DESTDIR)/usr/" "$(DESTDIR)/"
  '';

  makeFlags = [ "DESTDIR=$(out)" ];
  installTargets = [
    "install-bin"
    "install-doc"
  ];

  strictDeps = true;
  __structuredAttrs = true;

  passthru.tests.nixos = nixosTests.udp514-journal;

```
