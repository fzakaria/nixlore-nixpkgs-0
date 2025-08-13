From: "Kyesarri" <Kyesarri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ulauncher: dependency on webkitgtk_4 gives insecure dependency warning
Date: Wed, 13 Aug 2025 08:34:48 +0000
Message-ID: <430262.c3182757487@nixpkgs.nixlore.dev>
In-Reply-To: <430262@nixpkgs.nixlore.dev>
References: <430262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430262#issuecomment-3182757487
X-GitHub-Login: Kyesarri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Considering the volume of CVE surrounding libsoup2, is v3 a drop-in replacement?_

_If time permits tonight I'll take a look. Are other distros flagging this library as nixpkgs is?_

So looking into this some more it may require a fork, bringing webkitgtk_4_0 to webkitgtk_4_1 as they are not drop-in replacements for one another. Unless we were to write a patch.

If people wanted to continue using insecure package they could use:
nixpkgs.config.permittedInsecurePackages = [ "webkitgtk_4_0" ];

It would seem that Fedora have a patch included in their source:
https://src.fedoraproject.org/rpms/ulauncher/blob/rawhide/f/support-gir1.2-webkit2-4.1.patch

Looks like these are supplied in the upstream source, we are using webkit 4.0 and for this use case 4.1 should be a drop-in replacement.
