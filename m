From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: nullable package
Date: Sat, 18 Oct 2025 09:00:24 +0000
Message-ID: <434272.c3418057251@nixpkgs.nixlore.dev>
In-Reply-To: <434272@nixpkgs.nixlore.dev>
References: <434272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434272#issuecomment-3418057251
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval:
```
     (...) |        error: A definition for option `environment.systemPackages."[definition 59-entry 1]"' is not of type `package'. Definition values:
     (...) |        - In `/nix/store/mxxlyazgfs05wfv1v0f4llgb9qhs11lj-source/nixos/modules/programs/kdeconnect.nix':
     (...) |            [
     (...) |              <derivation kdeconnect-kde-25.08.2>
     (...) |            ]
```
You want `lib.optional_s_`.
