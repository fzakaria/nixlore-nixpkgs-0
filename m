From: "ashhhleyyy" <ashhhleyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keycloak: support passing extra arguments to kc.sh build
Date: Sat, 12 Sep 2026 21:38:27 +0000
Message-ID: <562698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562698
X-GitHub-Login: ashhhleyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some keycloak configuration options (eg., [client certificate lookup](https://www.keycloak.org/server/reverseproxy#_enabling_client_certificate_lookup)) require passing additional arguments to the `kc.sh build` command.

I'm not sure what the best approach between either a generic buildArguments input:
```nix
pkgs.keycloak.override {
  buildArguments = ["--spi-x509cert-lookup--provider=rfc9440"]
}
```
or some more structured configuration (which would probably be more work to maintain).

I'm happy to implement a PR for either of these, I just wanted to ask what seems like the better option first.

### Notify maintainers

@ngerstle @talyz @NickCao @leona-ya @ap-1 @kritdass @jefferyoo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562698
