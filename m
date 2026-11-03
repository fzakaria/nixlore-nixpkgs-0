From: "eprovst" <eprovst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix update script for multiviewer-for-f1 enable GPU acceleration and update to v2.16.1
Date: Tue, 03 Nov 2026 23:35:33 +0000
Message-ID: <579987.c6618248636@nixpkgs.nixlore.dev>
In-Reply-To: <579987@nixpkgs.nixlore.dev>
References: <579987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579987#issuecomment-6618248636
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are waiting for someone with commit rights to approve this as the update script and maintainer list is being changed. Future updates should be faster again.

Nix being Nix you can use overrides to update manually and not be stuck to the Flatpak or version in this repo. Something along the lines of:
```nix
(multiviewer-for-f1.overrideAttrs {
  version = "2.15.1";
  src = fetchurl {
    url = "https://releases.multiviewer.app/v/2.15.1/1/i_psXAkW9JlAIX-FY71KtEh9p1TCyhI7/multiviewer_2.15.1_amd64.deb";
    hash = "sha256-vtja1EJBxEzoSc/VXXQ2GGmjBrm11muQ9DUXsOBNgjU=";
  };
})
```

For later versions: change the version field and update the URL to the URL of the new .deb download, then rebuild. You'll get an error that the hashes don't match; fill the new hash from said error message in into your config and rebuild again, which should now succeed. Hope that helps!
