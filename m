From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/unifi: shutdown very slow due to mongodb
Date: Sun, 22 Mar 2026 22:53:33 +0000
Message-ID: <502333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502333
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When i shutdown the system the unifi takes about 5 minutes to terminate. This slows down the shutdown.

### Steps to reproduce

Shutdown system which causing unifi to stop. 

### Expected behaviour

Unifi service stops immediately. The service is defined as follows,

```
{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: let
 
  # Use pinned nixpkgs for MongoDB to avoid compilation
  pkgs-mongodb = import inputs.nixpkgs-mongodb {
    system = pkgs.system;
    config.allowUnfree = true;
  };
in {
  services.unifi.enable = true;
  services.unifi.mongodbPackage = pkgs-mongodb.mongodb;

  
}
```

### Screenshots

_No response_

### Relevant log output

```console
Mar 23 03:03:52 nas systemd[1]: Stopping UniFi controller daemon...
Mar 23 03:03:54 nas java[3102310]: 03:03:53,696 |-INFO in ch.qos.logback.classic.LoggerContext[default] - This is logback-classic version 1.5.21
Mar 23 03:03:54 nas java[3102310]: 03:03:53,700 |-INFO in ch.qos.logback.classic.util.ContextInitializer@44be0077 - Here is a list of configurators discovered as a service, by rank:
Mar 23 03:03:54 nas java[3102310]: 03:03:53,700 |-INFO in ch.qos.logback.classic.util.ContextInitializer@44be0077 -   org.springframework.boot.logging.logback.RootLogLevelConfigurator
Mar 23 03:03:54 nas java[3102310]: 03:03:53,700 |-INFO in ch.qos.logback.classic.util.ContextInitializer@44be0077 - They will be invoked in order until ExecutionStatus.DO_NOT_INVOKE_NEXT_IF_ANY is returned.
Mar 23 03:03:54 nas java[3102310]: 03:03:53,700 |-INFO in ch.qos.logback.classic.util.ContextInitializer@44be0077 - Constructed configurator of type class org.springframework.boot.logging.logback.RootLogLevelConfigurator
Mar 23 03:03:54 nas java[3102310]: 03:03:53,716 |-INFO in ch.qos.logback.classic.util.ContextInitializer@44be0077 - org.springframework.boot.logging.logback.RootLogLevelConfigurator.configure() call lasted 0 milliseconds. ExecutionStatus=INVOKE_NEXT_IF_ANY
Mar 23 03:03:54 nas java[3102310]: 03:03:53,716 |-INFO in ch.qos.logback.classic.util.ContextInitializer@44be0077 - Trying to configure with ch.qos.logback.classic.util.DefaultJoranConfigurator
Mar 23 03:03:54 nas java[3102310]: 03:03:53,717 |-INFO in ch.qos.logback.classic.util.ContextInitializer@44be0077 - Constructed configurator of type class ch.qos.logback.classic.util.DefaultJoranConfigurator
Mar 23 03:03:54 nas java[3102310]: 03:03:53,722 |-INFO in ch.qos.logback.classic.LoggerContext[default] - Found resource [logback-test.xml] at [jar:file:/var/lib/unifi/lib/ace.jar!/logback-test.xml]
Mar 23 03:03:54 nas java[3102310]: 03:03:53,734 |-INFO in ch.qos.logback.core.joran.spi.ConfigurationWatchList@2205a05d - URL [jar:file:/var/lib/unifi/lib/ace.jar!/logback-test.xml] is not of type file
Mar 23 03:03:54 nas java[3102310]: 03:03:53,887 |-INFO in ch.qos.logback.core.model.processor.ModelInterpretationContext@72ef8d15 - value "logs" substituted for "${logDir:-logs}"
Mar 23 03:03:54 nas java[3102310]: 03:03:53,888 |-INFO in ch.qos.logback.classic.model.processor.ConfigurationModelHandlerFull - Main configuration file URL: jar:file:/var/lib/unifi/lib/ace.jar!/logback-test.xml
Mar 23 03:03:54 nas java[3102310]: 03:03:53,890 |-INFO in ch.qos.logback.classic.model.processor.ConfigurationModelHandlerFull - FileWatchList= {}
Mar 23 03:03:54 nas java[3102310]: 03:03:53,890 |-INFO in ch.qos.logback.classic.model.processor.ConfigurationModelHandlerFull - URLWatchList= {}

***********
Mar 23 03:03:54 nas java[3102310]: 03:03:54,232 |-INFO in ch.qos.logback.core.model.processor.AppenderRefModelHandler - Attaching appender named [AnalyticsAppender] to Logger[ROOT]
Mar 23 03:03:54 nas java[3102310]: 03:03:54,232 |-INFO in ch.qos.logback.core.model.processor.DefaultProcessor@3fce8fd9 - End of configuration.
Mar 23 03:03:54 nas java[3102310]: 03:03:54,233 |-INFO in ch.qos.logback.classic.joran.JoranConfigurator@609bcfb6 - Registering current configuration as safe fallback point
Mar 23 03:03:54 nas java[3102310]: 03:03:54,233 |-INFO in ch.qos.logback.classic.util.ContextInitializer@44be0077 - ch.qos.logback.classic.util.DefaultJoranConfigurator.configure() call lasted 516 milliseconds. ExecutionStatus=DO_NOT_INVOKE_NEXT_IF_ANY
Mar 23 03:03:54 nas java[1839820]: org.tuckey.web.filters.urlrewrite.UrlRewriteFilter INFO: destroy called
Mar 23 03:03:55 nas java[1839820]: Exception in thread "Thread-33" java.lang.IllegalStateException: org.springframework.boot.web.servlet.context.AnnotationConfigServletWebApplicationContext@24277327 has been closed already
Mar 23 03:03:55 nas java[1839820]:         at org.springframework.context.support.AbstractApplicationContext.assertBeanFactoryActive(AbstractApplicationContext.java:1259)
Mar 23 03:03:55 nas java[1839820]:         at org.springframework.context.support.AbstractApplicationContext.getBean(AbstractApplicationContext.java:1292)
Mar 23 03:03:55 nas java[1839820]:         at com.ubnt.service.kSOuWE.kHVa(Unknown Source)
Mar 23 03:03:55 nas java[1839820]:         at com.ubnt.ace.Launcher.lambda$startInCurrentProcess$0(Unknown Source)
Mar 23 03:03:55 nas java[1839820]:         at java.base/java.lang.Thread.run(Thread.java:840)
Mar 23 03:08:56 nas systemd[1]: unifi.service: State 'final-sigterm' timed out. Killing.
Mar 23 03:08:56 nas systemd[1]: unifi.service: Killing process 1841815 (mongod) with signal SIGKILL.
Mar 23 03:08:56 nas systemd[1]: unifi.service: Failed with result 'timeout'.
Mar 23 03:08:56 nas systemd[1]: Stopped UniFi controller daemon.
Mar 23 03:08:56 nas systemd[1]: unifi.service: Consumed 35min 27.9
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.77, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`


### Notify maintainers

@globin  @Patryk27 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502333
