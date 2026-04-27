From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/strings.concatLines now returns newline for empty lists
Date: Mon, 27 Apr 2026 22:38:19 +0000
Message-ID: <514235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514235
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#506077 refactored `concatLines` to be `str: concatStringsSep "\n" str + "\n"` instead of `concatMapStrings (s: s + "\n")`. This has the downside of always including `\n`, even for empty lists (which `concatMapStrings` did not - it returned an empty string).

This seems like a breaking change to me, as I have a number of shell scripts reading files generated using `concatLines` and there is now a blank line in files causing issues (I admit the scripts should be more robust).

@llakala @hsjobeki any thoughts on this? If it's just me seeing this as an issue then happy to close this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514235
