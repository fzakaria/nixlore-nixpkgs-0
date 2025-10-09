From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/fonts: Bitmap fonts are filtered by fontconfig
Date: Thu, 09 Oct 2025 17:14:47 +0000
Message-ID: <449657.c3386818422@nixpkgs.nixlore.dev>
In-Reply-To: <449657@nixpkgs.nixlore.dev>
References: <449657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449657#issuecomment-3386818422
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:
```nix
  fonts.fontconfig.localConf = ''
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <description>Accept bitmap fonts</description>
<!-- Accept bitmap fonts -->
 <selectfont>
  <acceptfont>
   <pattern>
     <patelt name="outline"><bool>false</bool></patelt>
   </pattern>
  </acceptfont>
 </selectfont>
</fontconfig>
  '';
```
