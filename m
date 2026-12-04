From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security/acme: default keyType policy
Date: Fri, 04 Dec 2026 14:18:57 +0000
Message-ID: <597512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597512
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the `security.acme.defaults.keyType` option defaults to "ec256", but Lego's default is "ec384". I expect that their default will change to "MLDSA44" (or another ML-DSA parameter set) in the next couple months.

I was initially wondering if @NixOS/acme would be willing to consider deferring to Lego for the default key type (by making the option default value `null` and then omitting the `--key-type` flag in that case), but I see that the key type is included in the various cache hashes, which I won't say is wrong. It looks like the NixOS default has not changed since at least 2021.

I would like to know what the ACME team's policy around the default value for this option is. If there is no policy, I would propose that the policy be that the NixOS default should track the Lego default.

(Aside: if there's some place where the ACME team publishes its policies, I couldn't find it, so it would be good to fix that, too.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597512
