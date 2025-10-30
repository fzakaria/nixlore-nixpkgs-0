From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts-mod-vault: init at 1.3.0
Date: Thu, 30 Oct 2025 20:37:31 +0000
Message-ID: <447885.c3470033012@nixpkgs.nixlore.dev>
In-Reply-To: <447885@nixpkgs.nixlore.dev>
References: <447885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447885#issuecomment-3470033012
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea about not showing (it shows for me[^1]), but it's not gonna execute anything[^2]:
- the executable is separated with underscores
```console
$ ls result/bin -lah
итого 4,0K
dr-xr-xr-x 2 root root   57 янв  1  1970 .
dr-xr-xr-x 5 root root   41 янв  1  1970 ..
-r-xr-xr-x 2 root root 2,4K янв  1  1970 tts_mod_vault
lrwxrwxrwx 2 root root   34 янв  1  1970 .tts_mod_vault-wrapped -> ../app/tts-mod-vault/tts_mod_vault
```
- but the desktop entry uses hyphens
```ini
[Desktop Entry]
Categories=Utility
Comment=Tabletop Simulator Mod Vault
Exec=tts-mod-vault # this line specifically
Icon=tts-mod-vault
Name=TTS Mod Vault
Type=Application
Version=1.5
```
`meta.mainProgram` also uses the hyphenated version

Feel free to open a PR to fix this

[^1]: https://github.com/user-attachments/assets/e593c4d0-6781-49d0-9906-afb8b71099cf
[^2]: https://github.com/user-attachments/assets/02b6a388-7d29-4f4e-ba6a-74f1aefece21
