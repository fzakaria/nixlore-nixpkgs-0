From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: mark as insecure due to accepting eMudhra TLS certs
Date: Mon, 09 Nov 2026 02:37:59 +0000
Message-ID: <584791.c6730908582@nixpkgs.nixlore.dev>
In-Reply-To: <584791@nixpkgs.nixlore.dev>
References: <584791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584791#issuecomment-6730908582
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce, how did you test this? If I run
```
result/bin/qutebrowser -T https://emudhra.we-have-a-problem.com/
```
with Nixpkgs at cde6a2f2d567317767c02db997df64519be269cb I don't see any of those certificates being accepted.

https://github.com/user-attachments/assets/ce75744e-179c-403d-b096-b0d9073a9877

https://github.com/user-attachments/assets/fba83efc-dea9-41bb-a3f5-a77d8420b751

Besides, this doesn't even make sense. qtwebengine uses NSS and picks the CAs from the system trust store via p11-kit (see the [custom-ca](https://hydra.nixos.org/job/nixos/release-26.05/nixos.tests.custom-ca.qutebrowser.aarch64-linux) test), it doesn't have any vendored files AFAIK. Also, if anything, this would be an issue with qtwebengine, not with qutebrowser.

Please, revert this.
