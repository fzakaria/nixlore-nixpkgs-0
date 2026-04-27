From: "ssnoer" <ssnoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Mon, 27 Apr 2026 13:14:12 +0000
Message-ID: <513522.c4327254806@nixpkgs.nixlore.dev>
In-Reply-To: <513522@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#issuecomment-4327254806
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install and build method mirrors the install and build method from the source repo install.sh (https://github.com/Toastberries/fcitx5-sitelen-pona/blob/main/install.sh)

e.g. the build function from source
```bash
do_build() {
    printf "[*] mi pali e lipu \".dict\" tan lipu open... // Building .dict files from source tables...\n"
    mkdir -p "$TABLE_DIR"
    for file in "$SRC_DIR/table_sources"/*; do
        libime_tabledict "$file" "$TABLE_DIR/$(basename "$file" .txt).dict"
    done

    printf "[✓] pali li pini pona! // Successfully built!\n"
}
```

from nix
```bash
mkdir -p fcitx5/table
for file in table_sources/*; do
  libime_tabledict "$file" "fcitx5/table/$(basename "$file" .txt).dict"
done
```
