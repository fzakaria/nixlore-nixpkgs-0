From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: use env var instead of %d
Date: Sun, 12 Jul 2026 09:30:04 +0000
Message-ID: <540984.c4950688744@nixpkgs.nixlore.dev>
In-Reply-To: <540984@nixpkgs.nixlore.dev>
References: <540984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540984#issuecomment-4950688744
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a test-case for this, please?
Doesn't have to be fancy, but maybe extract some of the `settings` in the matrix-authentication-service test into

```
extraConfigFiles = [
  (pkgs.writeText "extra.yaml" (builtins.toJSON {
    some_setting_extracted_out_of_the_settings_option = ...;
  })
];
```

Just to be sure the code-path is actually covered?
