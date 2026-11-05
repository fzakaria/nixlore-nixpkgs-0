From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl should try another mirror after a hash mismatch
Date: Thu, 05 Nov 2026 09:52:57 +0000
Message-ID: <583546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583546
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My internet service provider blocks certain domains, and MITMs them to insert a pretty-looking "blocked" page (and to advertise their television services). This sometimes causes problems with nixos.

A prime example of that is `mullvad-browser`, for which the first mirror (cdn.mullvad.net) is blocked, while the second one (github.com) isn't. This causes fetchurl to retrieve the block page and fail with a hash error, when it could've just used the second mirror. In fact, if I add an iptables that prevents connections to the block page, fetchurl succeeds.

For this reason I propose that fetchurl should check for a hash mismatch within the fetch script, and if the hash doesn't match, treat it as if the mirror is offline. This will also protect against malicious mirrors, or mirrors that, for example, return a "200 ok" even when the file was not found.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583546
