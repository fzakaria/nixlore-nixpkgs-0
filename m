From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Thu, 30 Oct 2025 18:48:43 +0000
Message-ID: <451380.r3401155792@nixpkgs.nixlore.dev>
In-Reply-To: <451380@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#pullrequestreview-3401155792
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, i seem to get an error launching monophony without having adwaita installed on my global system:
```
Traceback (most recent call last):
  File "/nix/store/lr6bwz8qfsyzmawk21jzhsmb4b851y2j-monophony-4.1.1/bin/.monophony-wrapped", line 14, in <module>
    gi.require_versions({
    ~~~~~~~~~~~~~~~~~~~^^
    	'Adw': '1', 'Gdk': '4.0', 'Gst': '1.0', 'GstAudio': '1.0', 'Gtk': '4.0'
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    })
    ^^
  File "/nix/store/d7k7dsw1faq1zm02jqmflsjr1r5d2c9i-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/__init__.py", line 145, in require_versions
    require_version(module_name, module_version)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/d7k7dsw1faq1zm02jqmflsjr1r5d2c9i-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Adw not available
```
perhaps adwaita is still required to be a build input? I'll investigate, but gi always trips me up like this.
