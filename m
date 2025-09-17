From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: Skip umlaut test that fails on ZFS
Date: Wed, 17 Sep 2025 23:36:17 +0000
Message-ID: <427579.c3304852905@nixpkgs.nixlore.dev>
In-Reply-To: <427579@nixpkgs.nixlore.dev>
References: <427579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427579#issuecomment-3304852905
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this is a bug in the host, not the package. File systems that behave like `utf8only=on & normalisation=formD` are not normal in Linux. In fact I think it's plainly wrong that so many ZFS guides recommend that configuration, precisely because it is not the expected behavior of Linux file systems, which breaks tests that test for the expected behavior of Linux file systems.
