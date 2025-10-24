From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/ceph: move to by-name
Date: Fri, 24 Oct 2025 12:38:03 +0000
Message-ID: <455186.r3376198936@nixpkgs.nixlore.dev>
In-Reply-To: <455186@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186#pullrequestreview-3376198936
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, I left 2 minor comments, and will push a fix for them on top of this PR (that does not change the eval).

From my perspective this can me merged independent of whteher @benaryorg wants to implement those.

I built it and tests pass.

---

This PR indeed greatly reduces the diff to https://github.com/NixOS/nixpkgs/pull/443671, so it will make that one easier to review.

---

Side remark: I noticed this output:

```
/nix/store/av6vjncjgylmdakdxgf2ni91vqmnd34z-wrap-python-hook/nix-support/setup-hook: line 84: warning: command substitution: ignored null byte in input
Rewriting ELF>0Y@���@8@$#@@PPPSSH�>H�>�>�>�>q�q�@A@A@A..@ho@ho@ho���2h�sh�sh�s��\o�\o�\o@�\o�\o�\o  @ho@ho@hS�td�\o�\o�\o@P�td�OK�OK�OK��Q�tdR�td@ho@ho@ho�w�w/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/ld-linux-x86-64.so.2�h#!WKF!X�A�F7m`��\�H
         Vz  M�M�]��7�R+BQ$y         3�J~�8�! to #!/nix/store/sm8xkb2i0b6dbsll92iyfavy0b0cw0p6-python3-3.11.14
```

That's independent from this PR, but might be good to understand why such binary gets rewritten to a text hashbang, or if this is due to my terminal, how that comes to be.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
