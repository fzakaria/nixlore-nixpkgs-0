From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not possible to fetchNextcloudApp with sha512
Date: Fri, 22 Aug 2025 15:38:17 +0000
Message-ID: <435915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435915
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `services.nextcloud`, for all extra apps for Nextcloud it is necessary to use `fetchNextcloudApp`. The problem is that it only accepts sha256 and by default the website of Nextcloud offers sha512. This even is an integrity and security risk to use a different sha hash since we need to download the release and generate a new one, and also check the sha512 matches to see if the app has not be tampered with.

Solution: implement direct `sha512` parameter on `fetchNextcloudApp`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435915
