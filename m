From: "Gamermoments6793" <Gamermoments6793@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-ftl: lists are not removed when no longer in configuration.nix
Date: Sat, 04 Jul 2026 19:30:40 +0000
Message-ID: <505714.c4883564757@nixpkgs.nixlore.dev>
In-Reply-To: <505714@nixpkgs.nixlore.dev>
References: <505714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505714#issuecomment-4883564757
X-GitHub-Login: Gamermoments6793
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this comment in-case it helps towards the progress of getting this bug solved.

While getting this set up with Claude, I ran into the same issue — and found another consequence of the same root cause that should be noted here.

The setup script isn't just add-only, it's also not idempotent — it fails the unit on every boot after the first successful one.

Since pihole-ftl-setup blindly POSTs every declared list on each run, a list that already exists in gravity.db comes back as an API error, which sets any_failed=1 and fails the whole unit:

Adding list: {"address":"https://cdn.jsdelivr.net/gh/hagezi/dns-blocklists@latest/adblock/pro.plus.txt","comment":"hagezi pro.plus","enabled":true,"type":"block"}
Error: {
  "key": "database_error",
  "message": "Could not add to gravity database",
  "hint": "UNIQUE constraint failed: adlist.address, adlist.type"
}
pihole-ftl-setup.service: Main process exited, code=exited, status=1/FAILURE

Repro: declare any list, rebuild (works, list added), then reboot or systemctl restart pihole-ftl-setup — permanent failed unit from then on. Verified on 26.05 (pihole-ftl 6.6.2); the setup script on current unstable (b5aa0fb) is byte-identical, so it reproduces there too.

So a fix for this issue probably wants to make the script properly convergent rather than just handling removals: query the existing lists via GetFTLData "lists", add what's missing, (optionally) remove what's absent from config. We're running a systemd.services.pihole-ftl-setup.script = lib.mkForce ... override that does the add-missing/skip-existing half and it's been solid. 

Happy to share the override that Claude made if you guys are alright with referencing vibecoded solutions. Purposely made this a comment instead of contributing code so the pros (you guys) can manually write good code while I vibecode my own duck-tape solutions for myself while sharing discoveries that might help you guys out. Best of luck.
