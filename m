From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: security/reproducibility problem with native libraries/java installation
Date: Thu, 01 Oct 2026 04:12:25 +0000
Message-ID: <562371.c5924586005@nixpkgs.nixlore.dev>
In-Reply-To: <562371@nixpkgs.nixlore.dev>
References: <562371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562371#issuecomment-5924586005
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I've done is, via home manager, though there's no reason you can't do it without it, is have the system link the Java installations to symlinks in my home directory.
```
~/java 
✔ >>  ls -l
lrwxrwxrwx - krutonium 30 Sep 19:52  jdk8 -> /nix/store/9wcx5agk6hbig68y9cp4mrkwc3hi15ph-home-manager-files/java/jdk8
lrwxrwxrwx - krutonium 30 Sep 19:52  jdk11 -> /nix/store/9wcx5agk6hbig68y9cp4mrkwc3hi15ph-home-manager-files/java/jdk11
lrwxrwxrwx - krutonium 30 Sep 19:52  jdk17 -> /nix/store/9wcx5agk6hbig68y9cp4mrkwc3hi15ph-home-manager-files/java/jdk17
lrwxrwxrwx - krutonium 30 Sep 19:52  jdk21 -> /nix/store/9wcx5agk6hbig68y9cp4mrkwc3hi15ph-home-manager-files/java/jdk21
lrwxrwxrwx - krutonium 30 Sep 19:52  jdk25 -> /nix/store/9wcx5agk6hbig68y9cp4mrkwc3hi15ph-home-manager-files/java/jdk25
```
```nix
{
    let
      javaVersions = {
        jdk8 = pkgs.jdk8;
        jdk11 = pkgs.jdk11;
        jdk17 = pkgs.jdk17;
        jdk21 = pkgs.jdk21;
        jdk25 = pkgs.jdk25;
      };

      javaLinks = lib.mapAttrs' (
        name: pkg:
        lib.nameValuePair "java/${name}" {
          source = pkg;
        }
      ) javaVersions;
  in
  {
    home.file = javaLinks;
  };
}
```

If you're feeling fancy you could also set the environment variables as well!
