From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UX: nixos-rebuild switch can take forever because curl has no timeout
Date: Sat, 07 Nov 2026 15:02:29 +0000
Message-ID: <584527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584527
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just waited about 20 minutes for a `nixos-rebuild switch`, because one packages download was extremely slow (it took 17:13 minutes after failed 6 times, https://github.com/NixOS/nixpkgs/issues/473244#issuecomment-6708445213). This is a horrible experience!

And i noticed that the curl command does not have a timeout set, so it could take forever when the host does not send an error.

`curl --location --max-redirs 20 --retry 3 --retry-all-errors --continue-at - --disable-epsv --cookie-jar cookies --user-agent curl/8.23.0 Nixpkgs/26.05 --insecure -C - --fail https://web.archive.org/web/20190526190814/http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip --output /build/file`

Since it can legitimately take 20 minutes, i suggest to set 30 or 60 minutes, so a system updates does not stay blocked for hours.

We should also systemically make sure that  `nixos-rebuild switch` does never get blocked for hours without doing anything useful. This happened to me many times the last years!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584527
