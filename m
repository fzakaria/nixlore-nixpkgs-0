From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ErsatzTV module should add packages required for transcoding to the path
Date: Tue, 02 Dec 2025 22:13:15 +0000
Message-ID: <467291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467291
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I am trying to setup ErsatzTV with hardware transcoding and I had to add the following configuration:
```
systemd.services.ersatztv = {
  path = with pkgs; [ libva-utils ];
};
```
I believe this is required when using VAAPI for transcoding because ErsatzTV tries to detect the feature available.

It would be useful to have the module expose either a way to add the necessary packages to the path (documenting what's needed for the various GPU drivers) or maybe even a way for the user to express which driver they want to use and then configure them automatically.

@allout58 as the maintainer of the package what do you think of this idea?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467291
