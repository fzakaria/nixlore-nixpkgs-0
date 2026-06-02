From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: serve assets below `...nginx.location`
Date: Tue, 02 Jun 2026 15:04:02 +0000
Message-ID: <526873.c4603746799@nixpkgs.nixlore.dev>
In-Reply-To: <526873@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873#issuecomment-4603746799
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module is currently broken if cgit is served on a location other than `/`. When I created the module I assumed cgit expected its assets relative to its `virtual-root` and the module serves them there, instead of `/cgit.css`/... .

The following config will result in cgit failing to load its assets:

```nix
{
  services.cgit."localhost" = {
    enable = true;
    nginx.location = "/cgit";
    scanPath = pkgs.emptyDirectory;
    gitHttpBackend.enable = false;
  };
}
```

```nginx
location /cgit/ {
    fastcgi_param CGIT_CONFIG "/nix/store/c7mw2jvv70q6kx9z15ydxlpjyyc0jwjf-cgitrc";
    fastcgi_param CONTENT_LENGTH "$content_length";
    fastcgi_param CONTENT_TYPE "$content_type";
    fastcgi_param DOCUMENT_ROOT "$document_root";
    fastcgi_param DOCUMENT_URI "$document_uri";
    fastcgi_param GATEWAY_INTERFACE "CGI/1.1";
    fastcgi_param HTTPS "$https if_not_empty";
    fastcgi_param HTTP_HOST "$server_name";
    fastcgi_param QUERY_STRING "$args";
    fastcgi_param REDIRECT_STATUS "200";
    fastcgi_param REMOTE_ADDR "$remote_addr";
    fastcgi_param REMOTE_PORT "$remote_port";
    fastcgi_param REQUEST_METHOD "$request_method";
    fastcgi_param REQUEST_SCHEME "$scheme";
    fastcgi_param REQUEST_URI "$request_uri";
    fastcgi_param SCRIPT_FILENAME "/nix/store/j4rxxsn35acfc782p7yr0bvgpr7bxdpj-cgit-1.3.1/cgit/cgit.cgi";
    fastcgi_param SCRIPT_NAME "$fastcgi_script_name";
    fastcgi_param SERVER_ADDR "$server_addr";
    fastcgi_param SERVER_NAME "$server_name";
    fastcgi_param SERVER_PORT "$server_port";
    fastcgi_param SERVER_PROTOCOL "$server_protocol";
    fastcgi_param SERVER_SOFTWARE "nginx/$nginx_version";
    fastcgi_split_path_info ^(/cgit)(/.+)$;
    fastcgi_param PATH_INFO $fastcgi_path_info;
    fastcgi_pass unix:/run/fcgiwrap-cgit-localhost.sock;
}
location = /cgit/cgit.css {
    alias /nix/store/j4rxxsn35acfc782p7yr0bvgpr7bxdpj-cgit-1.3.1/cgit/cgit.css;
}
location = /cgit/cgit.js {
    alias /nix/store/j4rxxsn35acfc782p7yr0bvgpr7bxdpj-cgit-1.3.1/cgit/cgit.js;
}
location = /cgit/cgit.png {
    alias /nix/store/j4rxxsn35acfc782p7yr0bvgpr7bxdpj-cgit-1.3.1/cgit/cgit.png;
}
location = /cgit/favicon.ico {
    alias /nix/store/j4rxxsn35acfc782p7yr0bvgpr7bxdpj-cgit-1.3.1/cgit/favicon.ico;
}
location = /cgit/robots.txt {
    alias /nix/store/j4rxxsn35acfc782p7yr0bvgpr7bxdpj-cgit-1.3.1/cgit/robots.txt;
}
```
