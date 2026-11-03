From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtModule: enable strictDeps
Date: Tue, 03 Nov 2026 19:27:15 +0000
Message-ID: <582716.c6613427092@nixpkgs.nixlore.dev>
In-Reply-To: <582716@nixpkgs.nixlore.dev>
References: <582716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582716#issuecomment-6613427092
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Few random log diffs but no non-noise output differences

# qtwebengine
This is weird because there are no differences in the output (after normalizing paths and IDs)
https://github.com/qt/qtwebengine/blob/8ddbb87f24d0650dc3920e15329d4aa0e22df780/src/webenginequick/ui/CMakeLists.txt#L38
```
libQt6WebEngineQuickDelegatesQml.so@ ⇒ libQt6WebEngineQuickDelegatesQml.so.6
libQt6WebEngineQuickDelegatesQml.so.6@ ⇒ libQt6WebEngineQuickDelegatesQml.so.6.140.0
libQt6WebEngineQuickDelegatesQml.so.6.140.0*
```
https://github.com/user-attachments/assets/560066e1-4159-454b-9cfe-8949c5e7417a

# qttranslations
https://github.com/user-attachments/assets/2ef01580-a3e8-4af8-8d00-3e332e6df7d1

https://github.com/user-attachments/assets/0b013a16-99d4-4c8d-bb38-ba23ce7260cd

It's because `qtToolsHook` runs with `hostOffset` but `qttools` is in `nativeBuildInputs` of `qttranslations` https://github.com/NixOS/nixpkgs/blob/4a002bbb33286e165f7af5b4595879d184deed28/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh#L39-L52

# qtdoc
https://github.com/user-attachments/assets/00635c79-7504-4c94-90c3-b6ac255c95b1
duplicate OPTIONAL_TOOLS_PATH removed
