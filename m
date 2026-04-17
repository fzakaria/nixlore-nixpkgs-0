From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: simplify postgresqlWithPackages function
Date: Fri, 17 Apr 2026 17:04:09 +0000
Message-ID: <509892.c4269872063@nixpkgs.nixlore.dev>
In-Reply-To: <509892@nixpkgs.nixlore.dev>
References: <509892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509892#issuecomment-4269872063
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said, not sure I follow, can you expand on that idea, please?

Happily, the general idea is:

The `generic` function gets a new parameter `extensions`. The we can `postgresql.override(previous: { extensions = previous.extensions ++ [newExtension] })`.

The user facing `withPackages` function can then be defined as:
```
          withPackages = f: this.override {
            extensions = ps: extensions ps ++ f ps;
          };
```

In the hope to simplify the communication of my idea, I vibecoded a quick prototype [here](https://github.com/m1-s/nixpkgs/commit/401ba54b91a5c68364670622a4404b94fab44505).

`nix-build -E '(import ./. {}).postgresql.withPackages (ps: [ ps.postgis ps.pg_repack ])'` this appears to work on the prototype branch. So the user interface is unchanged. Have not done any extensive testing on this and I am sure parts are broken so take it with a grain of salt.
