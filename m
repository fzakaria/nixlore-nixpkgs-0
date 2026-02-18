From: "xavwe" <xavwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins.epubmerge: init at 3.2.0
Date: Wed, 18 Feb 2026 03:49:11 +0000
Message-ID: <435104.c3918412935@nixpkgs.nixlore.dev>
In-Reply-To: <435104@nixpkgs.nixlore.dev>
References: <435104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435104#issuecomment-3918412935
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it again using the home manager module and this time it did not work. I think it was because the following line was missing in  `~/.config/calibre/customize.py.json`...
```diff
   "filetype_mapping": {},
   "plugin_customization": {},
   "plugins": {
+    "EpubMerge": "/home/nu/.config/calibre/plugins/epubmerge.zip"
   }
 }
```
I am not entirely sure... I think it worked the last time as I already had the line from a former manual install.

---

In my opinion registering the plugin is something home manager should do. The package itself from this PR works. Once I added the line it worked...

---

I converted this PR into a draft as I think that the home manager module has to be changed first. The package does not have any value without it...

  notes
I think `calibre-customize` can be used to add the plugin including the required entry in the  `~/.config/calibre/customize.py.json`. I am sill fairly new to home manager though.
@aguirre-matteo Can you look into this?
