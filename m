From: "amerocu" <amerocu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.locust: fix locust and locust.webui builds
Date: Thu, 18 Sep 2025 11:40:36 +0000
Message-ID: <441374.c3306995326@nixpkgs.nixlore.dev>
In-Reply-To: <441374@nixpkgs.nixlore.dev>
References: <441374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441374#issuecomment-3306995326
X-GitHub-Login: amerocu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying the package, it seems that the website distribution is not liked to the final binary correctly.
```
$ locust -f scripts/locustfile.py  --headless -u 2 -r 5 -t 10s --processes 4 --html "test_report.html"
# much output.....
[2025-09-18 10:17:47,036] thinkpadx1/INFO/locust.runners: The last worker quit, stopping test.
Traceback (most recent call last):
  File "/nix/store/2fyvb1nhxvq5h7f4wm6sid41f43jsqma-python3.13-locust-2.37.14/bin/.locust-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/lsi9zp529b1pwzjgi2mqfyf1sh6l3fn1-python3-3.13.6-env/lib/python3.13/site-packages/locust/main.py", line 683, in main
    save_html_report()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/lsi9zp529b1pwzjgi2mqfyf1sh6l3fn1-python3-3.13.6-env/lib/python3.13/site-packages/locust/main.py", line 667, in save_html_report
    html_report = get_html_report(environment, show_download_link=False)
  File "/nix/store/lsi9zp529b1pwzjgi2mqfyf1sh6l3fn1-python3-3.13.6-env/lib/python3.13/site-packages/locust/html.py", line 79, in get_html_report
    return render_template_from(
        "report.html",
    ...<27 lines>...
        theme=theme,
    )
  File "/nix/store/lsi9zp529b1pwzjgi2mqfyf1sh6l3fn1-python3-3.13.6-env/lib/python3.13/site-packages/locust/html.py", line 29, in render_template_from
    template = env.get_template(file)
  File "/nix/store/lsi9zp529b1pwzjgi2mqfyf1sh6l3fn1-python3-3.13.6-env/lib/python3.13/site-packages/jinja2/environment.py", line 1016, in get_template
    return self._load_template(name, globals)
           ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/lsi9zp529b1pwzjgi2mqfyf1sh6l3fn1-python3-3.13.6-env/lib/python3.13/site-packages/jinja2/environment.py", line 975, in _load_template
    template = self.loader.load(self, name, self.make_globals(globals))
  File "/nix/store/lsi9zp529b1pwzjgi2mqfyf1sh6l3fn1-python3-3.13.6-env/lib/python3.13/site-packages/jinja2/loaders.py", line 126, in load
    source, filename, uptodate = self.get_source(environment, name)
                                 ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/lsi9zp529b1pwzjgi2mqfyf1sh6l3fn1-python3-3.13.6-env/lib/python3.13/site-packages/jinja2/loaders.py", line 209, in get_source
    raise TemplateNotFound(
    ...<2 lines>...
    )
jinja2.exceptions.TemplateNotFound: 'report.html' not found in search path: '/nix/store/lsi9zp529b1pwzjgi2mqfyf1sh6l3fn1-python3-3.13.6-env/lib/python3.13/site-packages/locust/webui/dist'
```
A `preBuild` hook has been removed a while ago https://github.com/NixOS/nixpkgs/commit/339cd6b8a8044a534686d924060151eec404c407#diff-c71a51f2bd9ba0135d186b731d21c167499ea2f95c5477035f28f10671fba6deL55, but I think it's still needed to make locust find the site assets.

The following command works if `LOCUST_UI=${pkgs.python3Packages.locust.webui}`
```
$ locust -f scripts/locustfile.py -u 2 -r 5 -t 10s --processes 4 --build-path $LOCUST_UI/dist
```
The `--build-path` flag fixes only the web UI.
