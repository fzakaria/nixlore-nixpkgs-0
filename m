From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.wyoming.piper` uses unknown option `cuda` (should probably be `useCUDA`)
Date: Wed, 17 Sep 2025 08:25:58 +0000
Message-ID: <443686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443686
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling a `wyoming.piper` service fails with:

```
error: attribute 'cuda' missing
       at /nix/store/1xqlsrcmdw26ld0jicx7h5phds5c82mj-source/nixos/modules/services/home-automation/wyoming/piper.nix:178:32:
          177|               ]
          178|               ++ lib.optionals options.cuda [
             |                                ^
          179|                 "--use-cuda"
```

and references an non-existing option `cuda`:

https://github.com/NixOS/nixpkgs/blob/08b8f92ac6354983f5382124fef6006cade4a1c1/nixos/modules/services/home-automation/wyoming/piper.nix#L178-L180

and I believe it should be `useCUDA`

https://github.com/NixOS/nixpkgs/blob/069253cc0436d3a57081aeacd307cf268c288fa9/nixos/modules/services/home-automation/wyoming/piper.nix#L104

@mweinelt if I can further help with debugging please let me know :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443686
