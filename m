From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qmplay2-qt6: missed build input
Date: Mon, 04 May 2026 22:23:59 +0000
Message-ID: <516660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516660
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qmplay needs to have rubberband [155 line](https://github.com/zaps166/QMPlay2/blob/58ff02fb036f7e86f21abc10c238bf401977f936/io.github.zaps166.QMPlay2.Devel.json#L155)
without it qmplay don't have [keep audio pitch](https://github.com/zaps166/QMPlay2/issues/783) option
now i create overlay and its working
```
final: prev: {
  qmplay2-qt6 = prev.qmplay2-qt6.overrideAttrs (old: {
    buildInputs = old.buildInputs ++ [ prev.rubberband ];
  });
}
```
https://github.com/user-attachments/assets/b033302f-eaa9-42b1-9724-e7aacffb78be

@kashw2 @ProxyVT

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516660
