From: "Zorgosto" <Zorgosto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ente: ente systemd service: Failed to start Ente.io Museum API Server: go error
Date: Sun, 14 Dec 2025 21:31:48 +0000
Message-ID: <470849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470849
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The ente systemd service fails with an go error (see log below).

### Steps to reproduce

I followed this info to get ente photos running: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/ente.md
The photos website seems to be running but the museum api failes to start.
I tried using the unstable package release but didn't change anything.

### Expected behaviour

I expect the museum api to start and print credentials for the first login.

### Screenshots

_No response_

### Relevant log output

```console
Dez 14 21:41:24 safe systemd[1]: ente.service: Scheduled restart job, restart counter is at 4.
Dez 14 21:41:24 safe systemd[1]: Starting Ente.io Museum API Server...
Dez 14 21:41:24 safe systemd[1]: Started Ente.io Museum API Server.
Dez 14 21:41:25 safe ente[18915]: INFO[0000]main.go:109 main Booting up local server with commit #
Dez 14 21:41:25 safe ente[18915]: INFO[0000]main.go:915 setupDatabase Setting up db
Dez 14 21:41:25 safe ente[18915]: INFO[0000]main.go:922 setupDatabase Connected to DB
Dez 14 21:41:25 safe ente[18915]: INFO[0000]main.go:927 setupDatabase Pinged DB
Dez 14 21:41:25 safe ente[18915]: INFO[0000]main.go:936 setupDatabase Loaded migration scripts
Dez 14 21:41:25 safe ente[18915]: PANI[0000]main.go:938 setupDatabase Dirty database version 80. Fix and force version.
Dez 14 21:41:25 safe ente[18915]: panic: (*logrus.Entry) 0xc0015c8070
Dez 14 21:41:25 safe ente[18915]: goroutine 1 [running]:
Dez 14 21:41:25 safe ente[18915]: github.com/sirupsen/logrus.Entry.log({0x21ab500, 0xc0015c6030, {0x0, 0x0, 0x0}, 0x0, 0x0, {0x0, 0x0}, 0x0, ...}, ...)
Dez 14 21:41:25 safe ente[18915]:         github.com/sirupsen/logrus@v1.6.0/entry.go:259 +0x2fc
Dez 14 21:41:25 safe ente[18915]: github.com/sirupsen/logrus.(*Entry).Log(0xc0015c8000, 0x0, {0xc00101f648?, 0x1817180?, 0xc0015aa700?})
Dez 14 21:41:25 safe ente[18915]:         github.com/sirupsen/logrus@v1.6.0/entry.go:287 +0xa5
Dez 14 21:41:25 safe ente[18915]: github.com/sirupsen/logrus.(*Logger).Log(0x21ab500, 0x0, {0xc00101f648, 0x1, 0x1})
Dez 14 21:41:25 safe ente[18915]:         github.com/sirupsen/logrus@v1.6.0/logger.go:193 +0x58
Dez 14 21:41:25 safe ente[18915]: github.com/sirupsen/logrus.(*Logger).Panic(...)
Dez 14 21:41:25 safe ente[18915]:         github.com/sirupsen/logrus@v1.6.0/logger.go:234
Dez 14 21:41:25 safe ente[18915]: github.com/sirupsen/logrus.Panic(...)
Dez 14 21:41:25 safe ente[18915]:         github.com/sirupsen/logrus@v1.6.0/exported.go:129
Dez 14 21:41:25 safe ente[18915]: main.setupDatabase()
Dez 14 21:41:25 safe ente[18915]:         github.com/ente-io/museum/cmd/museum/main.go:938 +0x28e
Dez 14 21:41:25 safe ente[18915]: main.main()
Dez 14 21:41:25 safe ente[18915]:         github.com/ente-io/museum/cmd/museum/main.go:129 +0x4ad
Dez 14 21:41:25 safe systemd[1]: ente.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Dez 14 21:41:25 safe systemd[1]: ente.service: Failed with result 'exit-code'.
Dez 14 21:41:25 safe systemd[1]: ente.service: Scheduled restart job, restart counter is at 5.
Dez 14 21:41:25 safe systemd[1]: ente.service: Start request repeated too quickly.
Dez 14 21:41:25 safe systemd[1]: ente.service: Failed with result 'exit-code'.
Dez 14 21:41:25 safe systemd[1]: Failed to start Ente.io Museum API Server.
```

### Additional context

Relevant part of my nix config:
```
services.minio = {
    enable = true;
    #package = pkgs.unstable.minio;
    # ente's config must match this region!
    region = "us-east-1";
    # Please use a file, agenix or sops-nix to securely store your root user password!
    # MINIO_ROOT_USER=your_root_user
    # MINIO_ROOT_PASSWORD=a_randomly_generated_long_password
    rootCredentialsFile = config.age.secrets."safe/ente-minio".path;
  };

  systemd.services.minio.environment.MINIO_SERVER_URL = "https://minio.${domain}";

  # Proxy for minio
  networking.firewall.allowedTCPPorts = [
    80
    443
  ];

  services.nginx = {
    virtualHosts."minio.${domain}" = {
      #forceSSL = true;
      sslCertificate = ./cert.pem;
      sslCertificateKey = config.age.secrets."safe/ente.srv.asta.key".path;
      locations."/".proxyPass = "http://localhost:9000";
      # determine max file upload size
      extraConfig = ''
        client_max_body_size 16G;
        proxy_buffering off;
        proxy_request_buffering off;
      '';
    };
  };

  services.ente = {
    web = {
      enable = true;
      #package = pkgs.unstable.ente-web;
      domains = {
        accounts = "accounts.${domain}";
        albums = "albums.${domain}";
        cast = "cast.${domain}";
        photos = "photos.${domain}";
      };
    };
    api = {
      enable = true;
      #package = pkgs.unstable.museum;
      nginx.enable = true;
      # Create a local postgres database and set the necessary config in ente
      enableLocalDB = true;
      domain = "api.${domain}";
      # You can hide secrets by setting xyz._secret = file instead of xyz = value.
      # Make sure to not include any of the secrets used here directly
      # in your config. They would be publicly readable in the nix store.
      # Use agenix, sops-nix or an equivalent secret management solution.
      settings = {
        s3 = {
          use_path_style_urls = true;
          b2-eu-cen = {
            endpoint = "http://localhost:9000";
            region = "us-east-1";
            bucket = "ente";
            key._secret = config.age.secrets."safe/ente-minio-user".path;
            secret._secret = config.age.secrets."safe/ente-minio-pw".path;
          };
        };
        key = {
          # generate with: openssl rand -base64 32
          encryption._secret = config.age.secrets."safe/ente-key".path;
          # generate with: openssl rand -base64 64
          hash._secret = config.age.secrets."safe/ente-hash".path;
        };
        # generate with: openssl rand -base64 32
        jwt.secret._secret = config.age.secrets."safe/ente-jwt".path;
      };
    };
  };

  services.nginx = {
    recommendedProxySettings = true; # This is important!
    virtualHosts."accounts.${domain}" = {
      sslCertificate = ./cert.pem;
      sslCertificateKey = config.age.secrets."safe/ente.srv.asta.key".path;
    };
    #virtualHosts."albums.${domain}" = {
    #  sslCertificate = ./cert.pem;
    #  sslCertificateKey = config.age.secrets."safe/ente.srv.asta.key".path;
    #};
    virtualHosts."api.${domain}" = {
      sslCertificate = ./cert.pem;
      sslCertificateKey = config.age.secrets."safe/ente.srv.asta.key".path;
    };
    virtualHosts."cast.${domain}" = {
      sslCertificate = ./cert.pem;
      sslCertificateKey = config.age.secrets."safe/ente.srv.asta.key".path;
    };
    virtualHosts."photos.${domain}" = {
      sslCertificate = ./cert.pem;
      sslCertificateKey = config.age.secrets."safe/ente.srv.asta.key".path;
    };
  };
```

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.11 (Xantusia), 25.11.20251213.28bb483`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/iw28mqm7gwayj2apv2jqdi95mpsrrjzx-source`

### Notify maintainers

@oddlama 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470849
