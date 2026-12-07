From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wootility: add darwin support; wootility: 5.4.2 -> 5.4.3; wootility: add debtquity as maintainer
Date: Mon, 07 Dec 2026 10:57:15 +0000
Message-ID: <593907.rc4824268634@nixpkgs.nixlore.dev>
In-Reply-To: <593907.rc4805932302@nixpkgs.nixlore.dev>
References: <593907@nixpkgs.nixlore.dev> <593907.rc4805932302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593907#discussion_r4824268634
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wootility/update.sh b/pkgs/by-name/wo/wootility/update.sh

Since the files already contain the SRI hashes, it would be best to use them for the hashes as well (as was done before). The idea was to do the same for darwin with the url for mac. A yq command for this could look like `yq '.files[] | select(.url | test("arm64\\.dmg$")) | .sha512'` (not tested).
