From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: doesn't work anymore
Date: Thu, 07 Aug 2025 21:01:35 +0000
Message-ID: <430433.c3165691777@nixpkgs.nixlore.dev>
In-Reply-To: <430433@nixpkgs.nixlore.dev>
References: <430433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430433#issuecomment-3165691777
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've upgraded (`nix flake update`, it upgraded to the revision `c2ae88e026f9525daf89587f3cbee584b92b6134`)

It wiped the DB (i exported before upgrading)

When i try to create an account it fails

```txt
août 07 22:56:41 framework-16 open-webui[75208]: 2025-08-07 22:56:41.834 | ERROR    | open_webui.routers.auths:signup:665 - Signup error: (sqlite3.OperationalError) attempt to write a readonly database
août 07 22:56:41 framework-16 open-webui[75208]: [SQL: INSERT INTO user (id, name, email, role, profile_image_url, last_active_at, updated_at, created_at, api_key, settings, info, oauth_sub) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)]
août 07 22:56:41 framework-16 open-webui[75208]: [parameters: ('e78a20ac-a19d-4087-a4ed-72c44597cd4b', 'pinage404', 'pinage404+open-webui_localhost@gmail.com', 'admin', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAGQAAABkCAYAAABw4pVUAAAHJElEQVR4Xu2cz4tcRRDHe4ZJsomCQWIu3rKJ5qjobeMPxItHMXgQCUEUBC+CXvwfFAVPglEh5OBBRRR ... (2240 characters truncated) ... kkIKi00ZWIcjegDQXVZJpchAQ+bZQpGyV4lXfM6mUTKO0FAgIY1iBp5JPLWqAAkCUUokaecDxZWkhACRgpOmlnXkRf7JECCR+0fApB2+V3kBYj774CGd2xP8JSvz/4tpAzAAAAABJRU5ErkJggg==', 1754600201, 1754600201, 1754600201, None, 'null', 'null', None)]
août 07 22:56:41 framework-16 open-webui[75208]: (Background on this error at: https://sqlalche.me/e/20/e3q8) - {}
```
