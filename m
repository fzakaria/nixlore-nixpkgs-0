From: "niklasmohrin" <niklasmohrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: validator-nu: expose vnu-server and vnu-client
Date: Mon, 20 Jul 2026 22:43:19 +0000
Message-ID: <543998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543998
X-GitHub-Login: niklasmohrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NU validator comes with a server and client tool that can be used for fast command-line checking. The documentation can be found at https://validator.github.io/validator/docs/vnu-server.1.html and https://validator.github.io/validator/docs/vnu-client.1.html .

The validator-nu package ships a single binary `vnu` which essentially does `java -jar vnu.jar "$@"`. From the vnu docs, I see that we can run the server by invoking the right class in this jar file, however just doing `vnu nu.validator.servlet.Main` does not work (it just prints nothing and exits).

I got it to work by running
```bash
java -cp /nix/store/f563j7y7f9yz1pdwnxhd4irccf1l4780-validator-nu-25.12.12/share/java/vnu.jar nu.validator.servlet.Main
java -cp /nix/store/f563j7y7f9yz1pdwnxhd4irccf1l4780-validator-nu-25.12.12/share/java/vnu.jar nu.validator.client.HttpClient /path/to/test/file.html
```
I think it would be a great addition to the validator-nu package if there would be either
1. two additional binaries in `bin`, `vnu-server` and `vnu-client` which work as above, or
2. a `vnu-java` binary which is essentially `java -cp vnu.jar <user supplied arguments>`

I have very little experience with java packaging so I think I will be of little help in getting this right, but if there is anything I can do please let me know.

Maintainer ping: @andersk

Thanks for all your work on this :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543998
