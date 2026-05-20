From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qmplay2: yt-dlp update
Date: Wed, 20 May 2026 08:35:36 +0000
Message-ID: <522179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522179
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for now yt-dlp not working [without js runtime](https://github.com/yt-dlp/yt-dlp/wiki/EJS)

https://github.com/user-attachments/assets/5c83ab71-7c36-4c53-af9a-ab936ce0034b

 wrap app with runtime, i do overlay and its working
```
final: prev: {
  qmplay2-qt6 = prev.qmplay2-qt6.overrideAttrs (old: {
    buildInputs = (old.buildInputs or []) ++ [
      prev.deno
    ];

    postInstall = (old.postInstall or "") + ''
      wrapQtApp $out/bin/QMPlay2 \
        --prefix PATH : ${prev.lib.makeBinPath [ prev.deno ]}
    '';
  });
}
```
https://github.com/user-attachments/assets/5bf7640b-7b5a-477d-bc26-6498ca0e06dc

(message about runtime disappeared current error just because stream blocked, other videos works)

@ProxyVT
@kashw2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522179
