From: "criena" <criena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roundcube: extra plugins aren't integrated properly
Date: Fri, 19 Dec 2025 07:49:17 +0000
Message-ID: <468713.c3673970005@nixpkgs.nixlore.dev>
In-Reply-To: <468713@nixpkgs.nixlore.dev>
References: <468713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468713#issuecomment-3673970005
X-GitHub-Login: criena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Ma27,

thanks for picking this up.

This is my nginx config:

```
services.nginx = {
  enable = true;
  recommendedOptimisation = true;
  recommendedProxySettings = true;
  recommendedTlsSettings = true;
  resolver.addresses = [ "[::1]" ];
  virtualHosts = {
    "com.example.mail" = {
      default = true;
      extraConfig = ''
        add_header Alt-Svc 'h3=":$server_port"; ma=86400; persist=1, h2=":$server_port"; ma=86400; persist=1' always;
        add_header Strict-Transport-Security "max-age=31536000; preload" always;
        add_header X-Content-Type-Options "nosniff" always;
        add_header Permissions-Policy "camera=(), clipboard-read=(), clipboard-write=(), geolocation=(), microphone=(), payment=(), screen-wake-lock=(), usb=(), web-share=()" always;
        add_header Referrer-Policy "same-origin" always;
      '';
      forceSSL = true;
      http3_hq = true;
      kTLS = true;
      locations = {
        "/" = {
          extraConfig = ''
            location ~ \.php$ {
              fastcgi_pass unix:${config.services.phpfpm.pools.roundcube.socket};
              include ${pkgs.nginx}/conf/fastcgi_params;
              include ${pkgs.nginx}/conf/fastcgi.conf;
              try_files $uri =404;
            }
          '';
          index = "index.php";
        };
      };
      quic = true;
      reuseport = true;
      root = "${config.services.roundcube.package}/public_html";
      serverName = "mail.example.com";
      useACMEHost = "mail.example.com";
    };
  };
};
```

The only reference I have is in the root. And that is referring to the custom package, including custom_from. Are you doing it differently?

This is the config for roundcube itself:

```
services.roundcube = {
  configureNginx = false;
  dicts = with pkgs.aspellDicts; [ de en es nl ];
  enable = true;
  extraConfig = ''
    $config['db_dsnw'] = 'mysql://roundcube:XXXXXXXXXXXXX@localhost/roundcube';
    $config["default_host"] = "ssl://mail.example.com";
    $config["imap_auth_type"] = "PLAIN";
    $config["smtp_server"] = "tls://mail.example.com";
  '';
  package = pkgs.roundcube.withPlugins (plugins: [ plugins.custom_from ]);
  plugins = [
    "additional_message_headers"
    "archive"
    "attachment_reminder"
    "hide_blockquote"
    "http_authentication"
    "identity_select"
    "markasjunk"
    "new_user_identity"
    "newmail_notifier"
    "redundant_attachments"
    "show_additional_headers"
    "userinfo"
    "zipdownload"

    "custom_from"
  ];
};
```
