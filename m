From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keycloak: kc.sh export fails with a stacktrace
Date: Wed, 18 Mar 2026 05:10:00 +0000
Message-ID: <500927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500927
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I try to use kc.sh to generate an export of the Keycloak configuration, I get a stacktrace relating to the "providers" directory being missing. No export files are created.

### Steps to reproduce
```nix
    services.postgresql = {
      enable = true;
    };

    services.keycloak = {
      initialAdminPassword = lib.mkIf cfg.devMode "admin";

      database =
          {
            type = "postgresql";
            createLocally = true;
            username = "postgres";
            passwordFile =
              (pkgs.writeTextFile {
                name = "postgres-pw";
                text = "postgres";
              }).outPath;
          };

      settings = {
        hostname = "localhost";
        http-port = 8081;
        https-port = 443;
      };
    };

    networking.firewall.allowedTCPPorts = [ 8081 ];
  };

```
Run `kc.sh export --dir ~/out`

### Expected behaviour

A series of JSON files should be created in the out put dir, reflecting the Realms that are being exported.

### Screenshots

[kc.sh-log-output.log](https://github.com/user-attachments/files/26076534/kc.sh-log-output.log)

### Relevant log output
```console
(full log output in attachment)

2026-03-18 04:52:08,629 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[io.quarkus:quarkus-resteasy-common-spi /nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/deployment/io.quarkus.quarkus-resteasy-common-spi-3.27.2.jar runtime=false resources=null] to QuarkusClassLoader Augmentation Class Loader: PROD for keycloak
2026-03-18 04:52:08,629 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[io.quarkus:quarkus-smallrye-openapi-common-deployment /nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/deployment/io.quarkus.quarkus-smallrye-openapi-common-deployment-3.27.2.jar runtime=false resources=null] to QuarkusClassLoader Augmentation Class Loader: PROD for keycloak
2026-03-18 04:52:08,630 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[io.quarkus:quarkus-assistant-dev /nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/deployment/io.quarkus.quarkus-assistant-dev-3.27.2.jar runtime=false resources=null] to QuarkusClassLoader Augmentation Class Loader: PROD for keycloak
2026-03-18 04:52:08,631 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[io.quarkus:quarkus-smallrye-openapi-dev /nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/deployment/io.quarkus.quarkus-smallrye-openapi-dev-3.27.2.jar runtime=false resources=null] to QuarkusClassLoader Augmentation Class Loader: PROD for keycloak
2026-03-18 04:52:08,632 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[io.smallrye:smallrye-open-api-jaxrs /nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/deployment/io.smallrye.smallrye-open-api-jaxrs-4.0.12.jar runtime=false resources=null] to QuarkusClassLoader Augmentation Class Loader: PROD for keycloak
2026-03-18 04:52:08,632 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[io.smallrye:smallrye-open-api-spring /nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/deployment/io.smallrye.smallrye-open-api-spring-4.0.12.jar runtime=false resources=null] to QuarkusClassLoader Augmentation Class Loader: PROD for keycloak
2026-03-18 04:52:08,632 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[io.smallrye:smallrye-open-api-vertx /nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/deployment/io.smallrye.smallrye-open-api-vertx-4.0.12.jar runtime=false resources=null] to QuarkusClassLoader Augmentation Class Loader: PROD for keycloak
2026-03-18 04:52:08,635 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader.lifecycle] (main) Creating class loader QuarkusClassLoader:Augmentation Class Loader: PROD for keycloak@758c83d8: java.lang.RuntimeException: Created to log a stacktrace
	at io.quarkus.bootstrap.classloading.QuarkusClassLoader.<init>(QuarkusClassLoader.java:206)
	at io.quarkus.bootstrap.classloading.QuarkusClassLoader$Builder.build(QuarkusClassLoader.java:988)
	at io.quarkus.bootstrap.app.CuratedApplication.getOrCreateAugmentClassLoader(CuratedApplication.java:248)
	at io.quarkus.bootstrap.app.CuratedApplication.createAugmentor(CuratedApplication.java:107)
	at io.quarkus.deployment.mutability.ReaugmentTask.main(ReaugmentTask.java:70)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doReaugment(QuarkusEntryPoint.java:97)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doRun(QuarkusEntryPoint.java:55)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.main(QuarkusEntryPoint.java:37)
	at org.keycloak.quarkus.runtime.cli.Picocli.build(Picocli.java:917)
	at org.keycloak.quarkus.runtime.cli.command.Build.runCommand(Build.java:86)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.directBuild(AbstractAutoBuildCommand.java:106)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.runReAugmentation(AbstractAutoBuildCommand.java:94)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.callCommand(AbstractAutoBuildCommand.java:58)
	at org.keycloak.quarkus.runtime.cli.command.AbstractCommand.call(AbstractCommand.java:65)
	at org.keycloak.quarkus.runtime.cli.command.AbstractCommand.call(AbstractCommand.java:34)
	at picocli.CommandLine.executeUserObject(CommandLine.java:2031)
	at picocli.CommandLine.access$1500(CommandLine.java:148)
	at picocli.CommandLine$RunLast.executeUserObjectOfLastSubcommandWithSameParent(CommandLine.java:2469)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2461)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2423)
	at picocli.CommandLine$AbstractParseResultHandler.execute(CommandLine.java:2277)
	at picocli.CommandLine$RunLast.execute(CommandLine.java:2425)
	at picocli.CommandLine.execute(CommandLine.java:2174)
	at org.keycloak.quarkus.runtime.cli.Picocli.parseAndRun(Picocli.java:180)
	at org.keycloak.quarkus.runtime.KeycloakMain.main(KeycloakMain.java:102)
	at org.keycloak.quarkus.runtime.KeycloakMain.main(KeycloakMain.java:79)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doRun(QuarkusEntryPoint.java:69)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.main(QuarkusEntryPoint.java:37)
2026-03-18 04:52:09,282 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[/nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/app/keycloak.jar runtime=true resources=null] to QuarkusClassLoader Deployment Class Loader: PROD for keycloak
2026-03-18 04:52:09,283 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[/nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/../providers/p96gwmfyz64g77m5xf7x8kgw5yibg6fs-io_quarkiverse_systemd_notify_quarkus-systemd-notify-deployment-1.0.1.jar runtime=true resources=null] to QuarkusClassLoader Deployment Class Loader: PROD for keycloak
2026-03-18 04:52:09,283 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader] (main) Adding normal priority element io.quarkus.bootstrap.classloading.PathTreeClassPathElement[/nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/../providers/ril6w1h4vz5b7ld8rarfjdmqc8iz78mq-io_quarkiverse_systemd_notify_quarkus-systemd-notify-1.0.1.jar runtime=true resources=null] to QuarkusClassLoader Deployment Class Loader: PROD for keycloak
2026-03-18 04:52:09,284 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader.lifecycle] (main) Creating class loader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@3deb2326: java.lang.RuntimeException: Created to log a stacktrace
	at io.quarkus.bootstrap.classloading.QuarkusClassLoader.<init>(QuarkusClassLoader.java:206)
	at io.quarkus.bootstrap.classloading.QuarkusClassLoader$Builder.build(QuarkusClassLoader.java:988)
	at io.quarkus.bootstrap.app.CuratedApplication.createDeploymentClassLoader(CuratedApplication.java:389)
	at io.quarkus.runner.bootstrap.AugmentActionImpl.createProductionApplication(AugmentActionImpl.java:180)
	at io.quarkus.deployment.mutability.ReaugmentTask.main(ReaugmentTask.java:70)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doReaugment(QuarkusEntryPoint.java:97)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doRun(QuarkusEntryPoint.java:55)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.main(QuarkusEntryPoint.java:37)
	at org.keycloak.quarkus.runtime.cli.Picocli.build(Picocli.java:917)
	at org.keycloak.quarkus.runtime.cli.command.Build.runCommand(Build.java:86)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.directBuild(AbstractAutoBuildCommand.java:106)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.runReAugmentation(AbstractAutoBuildCommand.java:94)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.callCommand(AbstractAutoBuildCommand.java:58)
	at org.keycloak.quarkus.runtime.cli.command.AbstractCommand.call(AbstractCommand.java:65)
	at org.keycloak.quarkus.runtime.cli.command.AbstractCommand.call(AbstractCommand.java:34)
	at picocli.CommandLine.executeUserObject(CommandLine.java:2031)
	at picocli.CommandLine.access$1500(CommandLine.java:148)
	at picocli.CommandLine$RunLast.executeUserObjectOfLastSubcommandWithSameParent(CommandLine.java:2469)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2461)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2423)
	at picocli.CommandLine$AbstractParseResultHandler.execute(CommandLine.java:2277)
	at picocli.CommandLine$RunLast.execute(CommandLine.java:2425)
	at picocli.CommandLine.execute(CommandLine.java:2174)
	at org.keycloak.quarkus.runtime.cli.Picocli.parseAndRun(Picocli.java:180)
	at org.keycloak.quarkus.runtime.KeycloakMain.main(KeycloakMain.java:102)
	at org.keycloak.quarkus.runtime.KeycloakMain.main(KeycloakMain.java:79)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doRun(QuarkusEntryPoint.java:69)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.main(QuarkusEntryPoint.java:37)
2026-03-18 04:52:09,291 DEBUG [io.quarkus.deployment.QuarkusAugmentor] (main) Beginning Quarkus augmentation
2026-03-18 04:52:09,886 DEBUG [org.keycloak.quarkus.runtime.configuration.mappers.DatabasePropertyMappers] (main) No datasource option found for 'db-postgres-target-server-type'
2026-03-18 04:52:09,886 DEBUG [org.keycloak.quarkus.runtime.configuration.mappers.DatabasePropertyMappers] (main) No datasource option found for 'db-pool-max-lifetime'
2026-03-18 04:52:09,886 DEBUG [org.keycloak.quarkus.runtime.configuration.mappers.DatabasePropertyMappers] (main) No datasource option found for 'db-enabled-<datasource>'
2026-03-18 04:52:09,886 DEBUG [org.keycloak.quarkus.runtime.configuration.mappers.DatabasePropertyMappers] (main) No datasource option found for 'db-url-path'
2026-03-18 04:52:09,981 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource io.smallrye.config.ConfigSourceContext$ConfigSourceContextConfigSource with ordinal 2147483647
2026-03-18 04:52:09,981 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,023 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource io.smallrye.config.ConfigSourceContext$ConfigSourceContextConfigSource with ordinal 2147483647
2026-03-18 04:52:10,023 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=CliConfigSource] with ordinal 600
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=KcEnvVarConfigSource] with ordinal 500
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource SysPropConfigSource with ordinal 400
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource EnvConfigSource with ordinal 300
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/app/keycloak.jar!/application.properties] with ordinal 250
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/main/org.keycloak.keycloak-quarkus-server-26.5.5.jar!/application.properties] with ordinal 250
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=PersistedConfigSource] with ordinal 200
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=Build system] with ordinal 100
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=Runtime Properties] with ordinal 100
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource Quarkus platform with ordinal -2147482648
2026-03-18 04:52:10,034 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,080 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource io.smallrye.config.ConfigSourceContext$ConfigSourceContextConfigSource with ordinal 2147483647
2026-03-18 04:52:10,080 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,086 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource io.smallrye.config.ConfigSourceContext$ConfigSourceContextConfigSource with ordinal 2147483647
2026-03-18 04:52:10,086 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,089 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=CliConfigSource] with ordinal 600
2026-03-18 04:52:10,089 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=KcEnvVarConfigSource] with ordinal 500
2026-03-18 04:52:10,089 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource SysPropConfigSource with ordinal 400
2026-03-18 04:52:10,089 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource EnvConfigSource with ordinal 300
2026-03-18 04:52:10,089 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/app/keycloak.jar!/application.properties] with ordinal 250
2026-03-18 04:52:10,089 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/main/org.keycloak.keycloak-quarkus-server-26.5.5.jar!/application.properties] with ordinal 250
2026-03-18 04:52:10,089 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=PersistedConfigSource] with ordinal 200
2026-03-18 04:52:10,089 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource Profiles with ordinal 2147483647
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=CliConfigSource] with ordinal 600
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=KcEnvVarConfigSource] with ordinal 500
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/app/keycloak.jar!/application.properties] with ordinal 250
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/main/org.keycloak.keycloak-quarkus-server-26.5.5.jar!/application.properties] with ordinal 250
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/app/keycloak.jar!/application.properties] with ordinal 250
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/n8mldg31yzgvxh37f18ig4dcy92mii73-keycloak-26.5.5/lib/lib/main/org.keycloak.keycloak-quarkus-server-26.5.5.jar!/application.properties] with ordinal 250
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=PersistedConfigSource] with ordinal 200
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=Runtime Properties] with ordinal 100
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource Quarkus platform with ordinal -2147482648
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,273 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,328 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource SourceProperties with ordinal 100
2026-03-18 04:52:10,328 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,355 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource SourceProperties with ordinal 100
2026-03-18 04:52:10,355 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648
2026-03-18 04:52:10,902 DEBUG [io.quarkus.deployment] (main) Build steps with ambiguous name detected: io.quarkus.vertx.core.deployment.VertxCoreProcessor#build, using discriminator suffix for step id: io.quarkus.vertx.core.deployment.VertxCoreProcessor#build_9d6b7122fb368970c50c3a870d1f672392cd8afb
2026-03-18 04:52:10,905 DEBUG [io.quarkus.deployment] (main) Build steps with ambiguous name detected: io.quarkus.vertx.core.deployment.VertxCoreProcessor#build, using discriminator suffix for step id: io.quarkus.vertx.core.deployment.VertxCoreProcessor#build_ab8f5337a8a378f6d88c5272f38f49e13900f727
2026-03-18 04:52:10,946 DEBUG [io.quarkus.deployment] (main) Build steps with ambiguous name detected: io.quarkus.resteasy.reactive.server.deployment.ResteasyReactiveScanningProcessor#scanForParamConverters, using discriminator suffix for step id: io.quarkus.resteasy.reactive.server.deployment.ResteasyReactiveScanningProcessor#scanForParamConverters_dcdfdd2a310a09abe5ee3f0ed2b2bc49f36f3d07
2026-03-18 04:52:10,948 DEBUG [io.quarkus.deployment] (main) Build steps with ambiguous name detected: io.quarkus.resteasy.reactive.server.deployment.ResteasyReactiveScanningProcessor#scanForParamConverters, using discriminator suffix for step id: io.quarkus.resteasy.reactive.server.deployment.ResteasyReactiveScanningProcessor#scanForParamConverters_59e3169e3a646b7fcf3083416f558434b73816c5
2026-03-18 04:52:10,975 DEBUG [io.quarkus.deployment] (main) Build steps with ambiguous name detected: io.quarkus.hibernate.orm.deployment.HibernateOrmProcessor#build, using discriminator suffix for step id: io.quarkus.hibernate.orm.deployment.HibernateOrmProcessor#build_a958be72855d87e3746a083b7fb61d8b485d274a
2026-03-18 04:52:10,978 DEBUG [io.quarkus.deployment] (main) Build steps with ambiguous name detected: io.quarkus.hibernate.orm.deployment.HibernateOrmProcessor#build, using discriminator suffix for step id: io.quarkus.hibernate.orm.deployment.HibernateOrmProcessor#build_f8a7940eb2ef9fd7c299d0337b9a78cf235c7288
2026-03-18 04:52:11,096 INFO  [org.jboss.threads] (main) JBoss Threads version 3.9.1
2026-03-18 04:52:11,525 DEBUG [org.keycloak.quarkus.deployment.KeycloakProcessor] (build-6) Parsing default configuration for the User Profile provider
2026-03-18 04:52:11,535 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader.lifecycle] (main) Closing class loader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@3deb2326: java.lang.RuntimeException: Created to log a stacktrace
	at io.quarkus.bootstrap.classloading.QuarkusClassLoader.close(QuarkusClassLoader.java:748)
	at io.quarkus.runner.bootstrap.AugmentActionImpl.createProductionApplication(AugmentActionImpl.java:180)
	at io.quarkus.deployment.mutability.ReaugmentTask.main(ReaugmentTask.java:70)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doReaugment(QuarkusEntryPoint.java:97)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doRun(QuarkusEntryPoint.java:55)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.main(QuarkusEntryPoint.java:37)
	at org.keycloak.quarkus.runtime.cli.Picocli.build(Picocli.java:917)
	at org.keycloak.quarkus.runtime.cli.command.Build.runCommand(Build.java:86)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.directBuild(AbstractAutoBuildCommand.java:106)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.runReAugmentation(AbstractAutoBuildCommand.java:94)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.callCommand(AbstractAutoBuildCommand.java:58)
	at org.keycloak.quarkus.runtime.cli.command.AbstractCommand.call(AbstractCommand.java:65)
	at org.keycloak.quarkus.runtime.cli.command.AbstractCommand.call(AbstractCommand.java:34)
	at picocli.CommandLine.executeUserObject(CommandLine.java:2031)
	at picocli.CommandLine.access$1500(CommandLine.java:148)
	at picocli.CommandLine$RunLast.executeUserObjectOfLastSubcommandWithSameParent(CommandLine.java:2469)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2461)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2423)
	at picocli.CommandLine$AbstractParseResultHandler.execute(CommandLine.java:2277)
	at picocli.CommandLine$RunLast.execute(CommandLine.java:2425)
	at picocli.CommandLine.execute(CommandLine.java:2174)
	at org.keycloak.quarkus.runtime.cli.Picocli.parseAndRun(Picocli.java:180)
	at org.keycloak.quarkus.runtime.KeycloakMain.main(KeycloakMain.java:102)
	at org.keycloak.quarkus.runtime.KeycloakMain.main(KeycloakMain.java:79)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doRun(QuarkusEntryPoint.java:69)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.main(QuarkusEntryPoint.java:37)
2026-03-18 04:52:11,536 DEBUG [io.quarkus.bootstrap.classloading.QuarkusClassLoader.lifecycle] (main) Closing class loader QuarkusClassLoader:Augmentation Class Loader: PROD for keycloak@758c83d8: java.lang.RuntimeException: Created to log a stacktrace
	at io.quarkus.bootstrap.classloading.QuarkusClassLoader.close(QuarkusClassLoader.java:748)
	at io.quarkus.bootstrap.app.CuratedApplication.close(CuratedApplication.java:457)
	at io.quarkus.deployment.mutability.ReaugmentTask.main(ReaugmentTask.java:59)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doReaugment(QuarkusEntryPoint.java:97)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doRun(QuarkusEntryPoint.java:55)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.main(QuarkusEntryPoint.java:37)
	at org.keycloak.quarkus.runtime.cli.Picocli.build(Picocli.java:917)
	at org.keycloak.quarkus.runtime.cli.command.Build.runCommand(Build.java:86)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.directBuild(AbstractAutoBuildCommand.java:106)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.runReAugmentation(AbstractAutoBuildCommand.java:94)
	at org.keycloak.quarkus.runtime.cli.command.AbstractAutoBuildCommand.callCommand(AbstractAutoBuildCommand.java:58)
	at org.keycloak.quarkus.runtime.cli.command.AbstractCommand.call(AbstractCommand.java:65)
	at org.keycloak.quarkus.runtime.cli.command.AbstractCommand.call(AbstractCommand.java:34)
	at picocli.CommandLine.executeUserObject(CommandLine.java:2031)
	at picocli.CommandLine.access$1500(CommandLine.java:148)
	at picocli.CommandLine$RunLast.executeUserObjectOfLastSubcommandWithSameParent(CommandLine.java:2469)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2461)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2423)
	at picocli.CommandLine$AbstractParseResultHandler.execute(CommandLine.java:2277)
	at picocli.CommandLine$RunLast.execute(CommandLine.java:2425)
	at picocli.CommandLine.execute(CommandLine.java:2174)
	at org.keycloak.quarkus.runtime.cli.Picocli.parseAndRun(Picocli.java:180)
	at org.keycloak.quarkus.runtime.KeycloakMain.main(KeycloakMain.java:102)
	at org.keycloak.quarkus.runtime.KeycloakMain.main(KeycloakMain.java:79)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.doRun(QuarkusEntryPoint.java:69)
	at io.quarkus.bootstrap.runner.QuarkusEntryPoint.main(QuarkusEntryPoint.java:37)
ERROR: Failed to run 'export' command.
ERROR: io.quarkus.builder.BuildException: Build failure: Build failed due to errors
	[error]: Build step org.keycloak.quarkus.deployment.KeycloakProcessor#persistBuildTimeProperties threw an exception: java.lang.RuntimeException: The 'providers' directory does not exist or is not a valid directory.
	at org.keycloak.quarkus.runtime.Environment.getProviderFiles(Environment.java:128)
	at org.keycloak.quarkus.runtime.cli.Picocli.getNonPersistedBuildTimeOptions(Picocli.java:571)
	at org.keycloak.quarkus.deployment.KeycloakProcessor.persistBuildTimeProperties(KeycloakProcessor.java:799)
	at java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:733)
	at io.quarkus.deployment.ExtensionLoader$3.execute(ExtensionLoader.java:874)
	at io.quarkus.builder.BuildContext.run(BuildContext.java:255)
	at org.jboss.threads.ContextHandler$1.runWith(ContextHandler.java:18)
	at org.jboss.threads.EnhancedQueueExecutor$Task.doRunWith(EnhancedQueueExecutor.java:2651)
	at org.jboss.threads.EnhancedQueueExecutor$Task.run(EnhancedQueueExecutor.java:2630)
	at org.jboss.threads.EnhancedQueueExecutor.runThreadBody(EnhancedQueueExecutor.java:1622)
	at org.jboss.threads.EnhancedQueueExecutor$ThreadBody.run(EnhancedQueueExecutor.java:1589)
	at java.base/java.lang.Thread.run(Thread.java:1583)
	at org.jboss.threads.JBossThread.run(JBossThread.java:501)
ERROR: Build failure: Build failed due to errors
	[error]: Build step org.keycloak.quarkus.deployment.KeycloakProcessor#persistBuildTimeProperties threw an exception: java.lang.RuntimeException: The 'providers' directory does not exist or is not a valid directory.
	at org.keycloak.quarkus.runtime.Environment.getProviderFiles(Environment.java:128)
	at org.keycloak.quarkus.runtime.cli.Picocli.getNonPersistedBuildTimeOptions(Picocli.java:571)
	at org.keycloak.quarkus.deployment.KeycloakProcessor.persistBuildTimeProperties(KeycloakProcessor.java:799)
	at java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:733)
	at io.quarkus.deployment.ExtensionLoader$3.execute(ExtensionLoader.java:874)
	at io.quarkus.builder.BuildContext.run(BuildContext.java:255)
	at org.jboss.threads.ContextHandler$1.runWith(ContextHandler.java:18)
	at org.jboss.threads.EnhancedQueueExecutor$Task.doRunWith(EnhancedQueueExecutor.java:2651)
	at org.jboss.threads.EnhancedQueueExecutor$Task.run(EnhancedQueueExecutor.java:2630)
	at org.jboss.threads.EnhancedQueueExecutor.runThreadBody(EnhancedQueueExecutor.java:1622)
	at org.jboss.threads.EnhancedQueueExecutor$ThreadBody.run(EnhancedQueueExecutor.java:1589)
	at java.base/java.lang.Thread.run(Thread.java:1583)
	at org.jboss.threads.JBossThread.run(JBossThread.java:501)
ERROR: The 'providers' directory does not exist or is not a valid directory.
For more details run the same command passing the '--verbose' option. Also you can use '--help' to see the details about the usage of the particular command.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69-hardened1, NixOS, 26.05 (Yarara), 26.05.20260316.5b2c2d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/cncbwybi5fswwjkg9c76cgwm0bh6wsr9-source`

### Notify maintainers

@ngerstle @talyz @NickCao @leona-ya @ap-1

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500927
