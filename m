From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arctracker-link: init at 2.1.8
Date: Sat, 31 Oct 2026 00:05:34 +0000
Message-ID: <580698.c6536207456@nixpkgs.nixlore.dev>
In-Reply-To: <580698@nixpkgs.nixlore.dev>
References: <580698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580698#issuecomment-6536207456
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it needs additional configuration in home-manager to work:

```nix
  xdg.mimeApps = {
    associations.added = {
      "x-scheme-handler/arctracker-link" = "arctracker-link.desktop";
    };
    defaultApplications = {
      "x-scheme-handler/arctracker-link" = "arctracker-link.desktop";
    };
  };
```

Also, for some reason, it modifies `/home/perchun/.config/mimeapps.list` and home-manager later complains that the file is different during rebuild.
