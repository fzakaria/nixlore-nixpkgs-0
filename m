From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Develop a universal web service definition
Date: Tue, 04 Apr 2017 08:24:10 +0000
Message-ID: <22067.c291429089@nixpkgs.nixlore.dev>
In-Reply-To: <22067@nixpkgs.nixlore.dev>
References: <22067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22067#issuecomment-291429089
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a great suggestion. I would really like to see this moving forward. I'm new to Nix(OS) but as there hasn't been any activity for some time, I thought I'd sketch some ideas here just in case they are worth anything.

First, I like the syntax used to define sub-services for Apache. I just switched `subServices` to `webApps`, so the syntax could look something like (just rough sketching to get an idea):
```
services.nginx.virtualHosts."mydomain.com" = {
  ...
  webApps = [
    {
      app = "nextcloud";
      baseURL = "nextcloud/";
      database = "mysql";
      dbName = "nextcloud";
      ...
    }
    {
      app = "wordpress";
      baseURL = "wordpress/";
      database = "postgresql";
      dbName = "wordpress";
      ...
    }
    ...
  ];
  ...
};
```
The attribute `app` is used to determine the web application. The web application is given the config set from which the attribute `app` has been removed and some other attributes are added in order to tell the web application some server configuration, for instance, web server is nginx and virtual host is mydomain.com. Thus, each HTTP server service parses the lists of web apps for each virtual host and configures the web apps. The web app services are defined elsewhere (for instance, `services.webapps.<appname>`. That is, for each entry in the `webApps` list (lets call a single set entry `appCfg`), the web server service writes something like:
```
services.webapps."${appCfg.app}" = [
  (removeAttrs appCfg ["app"]) // {
    httpd = "nginx";
    vhost = "mydomain.com";
  };
];
```
Each `services.webapps.<appname>` is a *list* of configurations. This allows one to set up multiple instances of each web app, possibly even using different HTTP servers for them. Because each web app is given the HTTP server type (nginx, apache, lighttpd), they can make conditional configurations.

If I understood the current Apache sub-services solution correctly, the sub-services could only configure the virtual host (or the main server) but not other services. For instance, the sub-services couldn't configure databases, php-fpm or uWSGI instances. I might be wrong here. But anyway, configuring those should be possible and this approach should make it easily possible (I think).

So the main points in my suggestion are:

- User configures web app instances under the virtual host configuration using `subServices` or `webApps` or similar attribute.

- Each web app can have multiple instances.

- Each web app should get the information about which HTTP server is used so they can make nginx/apache/lighttpd specific customizations.

- Web apps can make "global" configurations, for instance, they can configure php-fpm or uWSGI services.
