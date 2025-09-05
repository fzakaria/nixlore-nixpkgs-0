From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stirling-pdf: fails to launch on x86_64-linux
Date: Fri, 05 Sep 2025 19:11:06 +0000
Message-ID: <440379.c3259460785@nixpkgs.nixlore.dev>
In-Reply-To: <440379@nixpkgs.nixlore.dev>
References: <440379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440379#issuecomment-3259460785
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to some help from the matrix chat, I found a more descriptive command to give more detailed error logs:
```console
sudo journalctl -u stirling-pdf.service
```
I think judging by the timestamps, it started happening after playing around with traefik (now traefik is disabled).
I will provide two logs, one being the last successfull run and the other the first failing run, which both happened during the same boot (I probably did a nixos-rebuild which caused the stirling service to restart).

The log from when it would work normally:
```console
-- Boot 0afaeb7c121f40e3ad5a4bcf07dece84 --
Aug 07 12:47:38 nixos systemd[1]: Started stirling-pdf.service.
Aug 07 12:47:41 nixos Stirling-PDF[926]: Standard Commons Logging discovery in action with spring-jcl: please remove commons-logging.jar from classpath in order to avoid potential conflicts
Aug 07 12:47:42 nixos Stirling-PDF[926]:  ____ _____ ___ ____  _     ___ _   _  ____       ____  ____  _____
Aug 07 12:47:42 nixos Stirling-PDF[926]: / ___|_   _|_ _|  _ \| |   |_ _| \ | |/ ___|     |  _ \|  _ \|  ___|
Aug 07 12:47:42 nixos Stirling-PDF[926]: \___ \ | |  | || |_) | |    | ||  \| | |  _ _____| |_) | | | | |_
Aug 07 12:47:42 nixos Stirling-PDF[926]:  ___) || |  | ||  _ <| |___ | || |\  | |_| |_____|  __/| |_| |  _|
Aug 07 12:47:42 nixos Stirling-PDF[926]: |____/ |_| |___|_| \_\_____|___|_| \_|\____|     |_|   |____/|_|
Aug 07 12:47:42 nixos Stirling-PDF[926]: Powered by Spring Boot 3.3.5
Aug 07 12:47:42 nixos Stirling-PDF[926]: 12:47:42.948 [main] INFO  s.software.SPDF.SPdfApplication - Starting SPdfApplication v0.33.1 using Java 21.0.7 with PID 926 (/nix/store/3r455abchqimpsjkj31yr7wr9yv8ksq0-stirling-pdf-0.33.1/share/stirling-pdf/Stirling-PDF.jar started by stirling-pdf in /var/lib/private/stirling-pdf)
Aug 07 12:47:42 nixos Stirling-PDF[926]: 12:47:42.982 [main] INFO  s.software.SPDF.SPdfApplication - The following 1 profile is active: "default"
Aug 07 12:47:51 nixos Stirling-PDF[926]: Standard Commons Logging discovery in action with spring-jcl: please remove commons-logging.jar from classpath in order to avoid potential conflicts
Aug 07 12:48:00 nixos Stirling-PDF[926]: 12:48:00.080 [main] INFO  s.software.SPDF.SPdfApplication - Running configs ApplicationProperties(legal=ApplicationProperties.Legal(termsAndConditions=https://www.stirlingpdf.com/terms-and-conditions, privacyPolicy=https://www.stirlingpdf.com/privacy-policy, accessibilityStatement=, cookiePolicy=, impressum=), security=ApplicationProperties.Security(enableLogin=false, csrfDisabled=true, initialLogin=ApplicationProperties.Security.InitialLogin(username=), oauth2=ApplicationProperties.Security.OAUTH2(enabled=false, issuer=, clientId=, autoCreateUser=false, blockRegistration=false, useAsUsername=email, scopes=[openid, profile, email], provider=google, client=ApplicationProperties.Security.OAUTH2.Client(google=Google [clientId=, clientSecret=NULL, scopes=[https://www.googleapis.com/auth/userinfo.email, https://www.googleapis.com/auth/userinfo.profile], useAsUsername=email], github=GitHub [clientId=, clientSecret=NULL, scopes=[read:user], useAsUsername=login], keycloak=Keycloak [issuer=, clientId=, clientSecret=NULL, scopes=[openid, profile, email], useAsUsername=preferred_username])), saml2=stirling.software.SPDF.model.ApplicationProperties$Security$SAML2@104861ff, loginAttemptCount=5, loginResetTimeMinutes=120, loginMethod=all), system=ApplicationProperties.System(defaultLocale=en-US, googlevisibility=false, showUpdate=false, showUpdateOnlyAdmin=false, customHTMLFiles=false, tessdataDir=/usr/share/tessdata, enableAlphaFunctionality=false, enableAnalytics=false), ui=ApplicationProperties.Ui(appName=null, homeDescription=null, appNameNavbar=null), endpoints=ApplicationProperties.Endpoints(toRemove=[], groupsToRemove=[]), metrics=ApplicationProperties.Metrics(enabled=true), automaticallyGenerated=ApplicationProperties.AutomaticallyGenerated(UUID=2525cb46-2464-4ace-803c-002c92b152c4), enterpriseEdition=ApplicationProperties.EnterpriseEdition(enabled=false, maxUsers=0, customMetadata=ApplicationProperties.EnterpriseEdition.CustomMetadata(autoUpdateMetadata=false, author=username, creator=Stirling-PDF, producer=Stirling-PDF)), autoPipeline=ApplicationProperties.AutoPipeline(outputFolder=null), processExecutor=ApplicationProperties.ProcessExecutor(sessionLimit=ApplicationProperties.ProcessExecutor.SessionLimit(libreOfficeSessionLimit=1, pdfToHtmlSessionLimit=1, ocrMyPdfSessionLimit=2, pythonOpenCvSessionLimit=8, ghostScriptSessionLimit=16, weasyPrintSessionLimit=16, installAppSessionLimit=1, calibreSessionLimit=1), timeoutMinutes=ApplicationProperties.ProcessExecutor.TimeoutMinutes(libreOfficeTimeoutMinutes=30, pdfToHtmlTimeoutMinutes=20, ocrMyPdfTimeoutMinutes=30, pythonOpenCvTimeoutMinutes=30, ghostScriptTimeoutMinutes=30, weasyPrintTimeoutMinutes=30, installAppTimeoutMinutes=60, calibreTimeoutMinutes=30)))
Aug 07 12:48:01 nixos Stirling-PDF[926]: 12:48:01.297 [main] INFO  s.s.S.config.EndpointConfiguration - Total disabled endpoints: 2. Disabled endpoints: book-to-pdf, pdf-to-book
Aug 07 12:48:02 nixos Stirling-PDF[926]: 12:48:02.839 [main] INFO  s.s.S.c.s.d.DatabaseBackupHelper - Deleted oldest backup: backup_202507302221.sql
Aug 07 12:48:02 nixos Stirling-PDF[926]: 12:48:02.873 [main] INFO  s.s.S.c.s.d.DatabaseBackupHelper - Database export completed: configs/db/backup/backup_202508071248.sql
Aug 07 12:48:05 nixos Stirling-PDF[926]: 12:48:05.066 [main] WARN  o.s.s.c.a.a.c.InitializeUserDetailsBeanManagerConfigurer$InitializeUserDetailsManagerConfigurer - Global AuthenticationManager configured with an AuthenticationProvider bean. UserDetailsService beans will not be used for username/password login. Consider removing the AuthenticationProvider bean. Alternatively, consider using the UserDetailsService in a manually instantiated DaoAuthenticationProvider.
Aug 07 12:48:07 nixos Stirling-PDF[926]: 12:48:07.743 [main] INFO  s.software.SPDF.SPdfApplication - Started SPdfApplication in 26.205 seconds (process running for 29.639)
Aug 07 12:48:07 nixos Stirling-PDF[926]: 12:48:07.769 [scheduling-1] WARN  s.software.SPDF.utils.FileMonitor - not monitoring any directory, even the root directory itself: ./pipeline/watchedFolders
Aug 07 12:48:07 nixos Stirling-PDF[926]: 12:48:07.772 [main] INFO  s.software.SPDF.SPdfApplication - Stirling-PDF Started.
Aug 07 12:48:07 nixos Stirling-PDF[926]: 12:48:07.772 [main] INFO  s.software.SPDF.SPdfApplication - Navigate to http://localhost:8080
Aug 07 12:48:07 nixos Stirling-PDF[926]: 12:48:07.772 [scheduling-1] INFO  s.software.SPDF.utils.FileMonitor - Registered directory: ./pipeline/watchedFolders
Aug 07 13:47:20 nixos systemd[1]: Stopping stirling-pdf.service...
Aug 07 13:47:20 nixos systemd[1]: stirling-pdf.service: Deactivated successfully.
Aug 07 13:47:20 nixos systemd[1]: Stopped stirling-pdf.service.
Aug 07 13:47:20 nixos systemd[1]: stirling-pdf.service: Consumed 1min 9.945s CPU time, 634.8M memory peak, 187.3M read from disk, 44K written to disk.
```
The log lines right after the above, where stirling fails to run:
```console
Aug 07 13:47:25 nixos systemd[1]: Started stirling-pdf.service.
Aug 07 13:47:29 nixos Stirling-PDF[77540]: 13:47:29.205 [main] INFO  s.software.SPDF.SPDFApplication - Additional features in jar
Aug 07 13:47:29 nixos Stirling-PDF[77540]: 13:47:29.811 [main] INFO  s.s.c.c.ConfigInitializer - Settings file updated based on template changes.
Aug 07 13:47:29 nixos Stirling-PDF[77540]: 13:47:29.811 [main] INFO  s.software.SPDF.SPDFApplication - Settings file: ./configs/settings.yml
Aug 07 13:47:29 nixos Stirling-PDF[77540]: 13:47:29.815 [main] INFO  s.software.SPDF.SPDFApplication - Custom settings file: ./configs/custom_settings.yml
Aug 07 13:47:31 nixos Stirling-PDF[77540]:  ____ _____ ___ ____  _     ___ _   _  ____       ____  ____  _____
Aug 07 13:47:31 nixos Stirling-PDF[77540]: / ___|_   _|_ _|  _ \| |   |_ _| \ | |/ ___|     |  _ \|  _ \|  ___|
Aug 07 13:47:31 nixos Stirling-PDF[77540]: \___ \ | |  | || |_) | |    | ||  \| | |  _ _____| |_) | | | | |_
Aug 07 13:47:31 nixos Stirling-PDF[77540]:  ___) || |  | ||  _ <| |___ | || |\  | |_| |_____|  __/| |_| |  _|
Aug 07 13:47:31 nixos Stirling-PDF[77540]: |____/ |_| |___|_| \_\_____|___|_| \_|\____|     |_|   |____/|_|
Aug 07 13:47:31 nixos Stirling-PDF[77540]: Powered by Spring Boot 3.5.3
Aug 07 13:47:31 nixos Stirling-PDF[77540]: 13:47:31.591 [main] INFO  s.software.SPDF.SPDFApplication - Starting SPDFApplication v1.0.2 using Java 21.0.7 with PID 77540 (/nix/store/gvljqn9lp7gz8ndgb5n3hvr3bn7jd12f-stirling-pdf-1.0.2/share/stirling-pdf/Stirling-PDF.jar started by stirling-pdf in /var/lib/private/stirling-pdf)
Aug 07 13:47:31 nixos Stirling-PDF[77540]: 13:47:31.593 [main] INFO  s.software.SPDF.SPDFApplication - The following 1 profile is active: "security"
Aug 07 13:47:41 nixos Stirling-PDF[77540]: 13:47:41.246 [main] INFO  s.s.p.s.configuration.DatabaseConfig - Using default H2 database
Aug 07 13:47:48 nixos Stirling-PDF[77540]: 13:47:48.945 [main] WARN  s.s.SPDF.config.ExternalAppDepConfig - Missing dependency: unoconvert - Disabling group: Unoconvert (Affected features: File To PDF)
Aug 07 13:47:49 nixos Stirling-PDF[77540]: 13:47:49.419 [main] INFO  s.s.S.config.EndpointConfiguration - Disabled tool groups: Unoconvert (endpoints may have alternative implementations)
Aug 07 13:47:49 nixos Stirling-PDF[77540]: 13:47:49.420 [main] INFO  s.s.S.config.EndpointConfiguration - Disabled functional groups: enterprise
Aug 07 13:47:49 nixos Stirling-PDF[77540]: 13:47:49.420 [main] INFO  s.s.S.config.EndpointConfiguration - Total disabled endpoints: 1. Disabled endpoints: url-to-pdf
Aug 07 13:47:50 nixos Stirling-PDF[77540]: 13:47:50.577 [main] INFO  s.s.c.config.TempFileConfiguration - Created temporary directory: /tmp/stirling-pdf
Aug 07 13:47:51 nixos Stirling-PDF[77540]: 13:47:51.372 [main] INFO  s.software.common.util.FileMonitor - Monitoring directory: ./pipeline/watchedFolders
Aug 07 13:47:52 nixos Stirling-PDF[77540]: 13:47:52.390 [main] INFO  s.s.c.service.TempFileCleanupService - Created LibreOffice temp directory: /tmp/stirling-pdf/libreoffice
Aug 07 13:47:52 nixos Stirling-PDF[77540]: 13:47:52.391 [main] INFO  s.s.c.service.TempFileCleanupService - Running in Server-jar mode, using conservative cleanup strategy
Aug 07 13:47:52 nixos Stirling-PDF[77540]: 13:47:52.395 [main] INFO  s.s.c.service.TempFileCleanupService - Startup cleanup complete. Deleted 0 temporary files/directories
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.285 [main] ERROR s.s.p.s.service.DatabaseService - Error during database import: Constraint "CONSTRAINT_4" already exists; SQL statement:
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         
Aug 07 13:47:53 nixos Stirling-PDF[77540]: ALTER TABLE "PUBLIC"."USERS" ADD CONSTRAINT "PUBLIC"."CONSTRAINT_4" PRIMARY KEY("USER_ID") [90045-232]
Aug 07 13:47:53 nixos Stirling-PDF[77540]: org.h2.jdbc.JdbcSQLSyntaxErrorException: Constraint "CONSTRAINT_4" already exists; SQL statement:
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         
Aug 07 13:47:53 nixos Stirling-PDF[77540]: ALTER TABLE "PUBLIC"."USERS" ADD CONSTRAINT "PUBLIC"."CONSTRAINT_4" PRIMARY KEY("USER_ID") [90045-232]
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.message.DbException.getJdbcSQLException(DbException.java:644)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.message.DbException.getJdbcSQLException(DbException.java:489)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.message.DbException.get(DbException.java:223)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.message.DbException.get(DbException.java:199)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.ddl.AlterTableAddConstraint.tryUpdate(AlterTableAddConstraint.java:111)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.ddl.AlterTableAddConstraint.update(AlterTableAddConstraint.java:74)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.ddl.AlterTable.update(AlterTable.java:46)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.CommandContainer.update(CommandContainer.java:139)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.Command.executeUpdate(Command.java:304)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.Command.executeUpdate(Command.java:248)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.dml.RunScriptCommand.execute(RunScriptCommand.java:120)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.dml.RunScriptCommand.update(RunScriptCommand.java:71)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.CommandContainer.update(CommandContainer.java:139)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.Command.executeUpdate(Command.java:304)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.Command.executeUpdate(Command.java:248)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.jdbc.JdbcPreparedStatement.execute(JdbcPreparedStatement.java:262)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at com.zaxxer.hikari.pool.ProxyPreparedStatement.execute(ProxyPreparedStatement.java:44)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at com.zaxxer.hikari.pool.HikariProxyPreparedStatement.execute(HikariProxyPreparedStatement.java)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at stirling.software.proprietary.security.service.DatabaseService.executeDatabaseScript(DatabaseService.java:311)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at stirling.software.proprietary.security.service.DatabaseService.importDatabase(DatabaseService.java:137)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at stirling.software.proprietary.security.InitialSecuritySetup.init(InitialSecuritySetup.java:40)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/java.lang.reflect.Method.invoke(Method.java:580)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor$LifecycleMethod.invoke(InitDestroyAnnotationBeanPostProcessor.java:457)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor$LifecycleMetadata.invokeInitMethods(InitDestroyAnnotationBeanPostProcessor.java:401)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor.postProcessBeforeInitialization(InitDestroyAnnotationBeanPostProcessor.java:219)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.applyBeanPostProcessorsBeforeInitialization(AbstractAutowireCapableBeanFactory.java:429)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.initializeBean(AbstractAutowireCapableBeanFactory.java:1818)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:607)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.DefaultListableBeanFactory.instantiateSingleton(DefaultListableBeanFactory.java:1222)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.DefaultListableBeanFactory.preInstantiateSingleton(DefaultListableBeanFactory.java:1188)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.DefaultListableBeanFactory.preInstantiateSingletons(DefaultListableBeanFactory.java:1123)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.context.support.AbstractApplicationContext.finishBeanFactoryInitialization(AbstractApplicationContext.java:987)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.context.support.AbstractApplicationContext.refresh(AbstractApplicationContext.java:627)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.web.servlet.context.ServletWebServerApplicationContext.refresh(ServletWebServerApplicationContext.java:146)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.SpringApplication.refresh(SpringApplication.java:752)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.SpringApplication.refreshContext(SpringApplication.java:439)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.SpringApplication.run(SpringApplication.java:318)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at stirling.software.SPDF.SPDFApplication.main(SPDFApplication.java:131)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/java.lang.reflect.Method.invoke(Method.java:580)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.loader.launch.Launcher.launch(Launcher.java:102)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.loader.launch.Launcher.launch(Launcher.java:64)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.loader.launch.JarLauncher.main(JarLauncher.java:40)
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.291 [main] INFO  s.s.p.s.service.DatabaseService - Database import completed: configs/db/backup/backup_202508071248.sql
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.302 [main] WARN  o.h.e.jdbc.spi.SqlExceptionHelper - SQL Error: 42122, SQLState: 42S22
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.303 [main] ERROR o.h.e.jdbc.spi.SqlExceptionHelper - Column "U1_0.TEAM_ID" not found; SQL statement:
Aug 07 13:47:53 nixos Stirling-PDF[77540]: select u1_0.user_id,u1_0.api_key,u1_0.authenticationtype,u1_0.enabled,u1_0.is_first_login,u1_0.password,u1_0.role_name,u1_0.team_id,u1_0.username from users u1_0 where upper(u1_0.authenticationtype)=upper(?) [42122-232]
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.322 [main] WARN  o.s.b.w.s.c.AnnotationConfigServletWebServerApplicationContext - Exception encountered during context initialization - cancelling refresh attempt: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'initialSecuritySetup': Invocation of init method failed
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.323 [main] INFO  s.s.c.config.TempFileShutdownHook - Application shutting down, cleaning up temporary files
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.323 [main] INFO  s.s.c.config.TempFileShutdownHook - Shutdown cleanup complete. Deleted 0 temporary files/directories
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.324 [main] INFO  s.s.common.service.ResourceMonitor - Shutting down resource monitoring
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.325 [main] INFO  s.s.common.service.TaskManager - Shutting down job result cleanup executor
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.513 [main] ERROR o.s.boot.SpringApplication - Application run failed
Aug 07 13:47:53 nixos Stirling-PDF[77540]: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'initialSecuritySetup': Invocation of init method failed
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor.postProcessBeforeInitialization(InitDestroyAnnotationBeanPostProcessor.java:222)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.applyBeanPostProcessorsBeforeInitialization(AbstractAutowireCapableBeanFactory.java:429)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.initializeBean(AbstractAutowireCapableBeanFactory.java:1818)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:607)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.DefaultListableBeanFactory.instantiateSingleton(DefaultListableBeanFactory.java:1222)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.DefaultListableBeanFactory.preInstantiateSingleton(DefaultListableBeanFactory.java:1188)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.support.DefaultListableBeanFactory.preInstantiateSingletons(DefaultListableBeanFactory.java:1123)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.context.support.AbstractApplicationContext.finishBeanFactoryInitialization(AbstractApplicationContext.java:987)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.context.support.AbstractApplicationContext.refresh(AbstractApplicationContext.java:627)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.web.servlet.context.ServletWebServerApplicationContext.refresh(ServletWebServerApplicationContext.java:146)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.SpringApplication.refresh(SpringApplication.java:752)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.SpringApplication.refreshContext(SpringApplication.java:439)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.SpringApplication.run(SpringApplication.java:318)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at stirling.software.SPDF.SPDFApplication.main(SPDFApplication.java:131)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/java.lang.reflect.Method.invoke(Method.java:580)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.loader.launch.Launcher.launch(Launcher.java:102)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.loader.launch.Launcher.launch(Launcher.java:64)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.boot.loader.launch.JarLauncher.main(JarLauncher.java:40)
Aug 07 13:47:53 nixos Stirling-PDF[77540]: Caused by: org.springframework.dao.InvalidDataAccessResourceUsageException: could not prepare statement [Column "U1_0.TEAM_ID" not found; SQL statement:
Aug 07 13:47:53 nixos Stirling-PDF[77540]: select u1_0.user_id,u1_0.api_key,u1_0.authenticationtype,u1_0.enabled,u1_0.is_first_login,u1_0.password,u1_0.role_name,u1_0.team_id,u1_0.username from users u1_0 where upper(u1_0.authenticationtype)=upper(?) [42122-232]] [select u1_0.user_id,u1_0.api_key,u1_0.authenticationtype,u1_0.enabled,u1_0.is_first_login,u1_0.password,u1_0.role_name,u1_0.team_id,u1_0.username from users u1_0 where upper(u1_0.authenticationtype)=upper(?)]; SQL [select u1_0.user_id,u1_0.api_key,u1_0.authenticationtype,u1_0.enabled,u1_0.is_first_login,u1_0.password,u1_0.role_name,u1_0.team_id,u1_0.username from users u1_0 where upper(u1_0.authenticationtype)=upper(?)]
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.orm.jpa.vendor.HibernateJpaDialect.convertHibernateAccessException(HibernateJpaDialect.java:281)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.orm.jpa.vendor.HibernateJpaDialect.convertHibernateAccessException(HibernateJpaDialect.java:256)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.orm.jpa.vendor.HibernateJpaDialect.translateExceptionIfPossible(HibernateJpaDialect.java:241)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.orm.jpa.AbstractEntityManagerFactoryBean.translateExceptionIfPossible(AbstractEntityManagerFactoryBean.java:560)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.dao.support.ChainedPersistenceExceptionTranslator.translateExceptionIfPossible(ChainedPersistenceExceptionTranslator.java:61)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.dao.support.DataAccessUtils.translateIfNecessary(DataAccessUtils.java:343)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.dao.support.PersistenceExceptionTranslationInterceptor.invoke(PersistenceExceptionTranslationInterceptor.java:160)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.ReflectiveMethodInvocation.proceed(ReflectiveMethodInvocation.java:184)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.jpa.repository.support.CrudMethodMetadataPostProcessor$CrudMethodMetadataPopulatingMethodInterceptor.invoke(CrudMethodMetadataPostProcessor.java:136)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.ReflectiveMethodInvocation.proceed(ReflectiveMethodInvocation.java:184)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.JdkDynamicAopProxy.invoke(JdkDynamicAopProxy.java:223)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at jdk.proxy2/jdk.proxy2.$Proxy190.findByAuthenticationTypeIgnoreCase(Unknown Source)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at stirling.software.proprietary.security.service.UserService.migrateOauth2ToSSO(UserService.java:67)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/java.lang.reflect.Method.invoke(Method.java:580)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.support.AopUtils.invokeJoinpointUsingReflection(AopUtils.java:359)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.ReflectiveMethodInvocation.invokeJoinpoint(ReflectiveMethodInvocation.java:196)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.ReflectiveMethodInvocation.proceed(ReflectiveMethodInvocation.java:163)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.transaction.interceptor.TransactionAspectSupport.invokeWithinTransaction(TransactionAspectSupport.java:380)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.transaction.interceptor.TransactionInterceptor.invoke(TransactionInterceptor.java:119)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.ReflectiveMethodInvocation.proceed(ReflectiveMethodInvocation.java:184)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.CglibAopProxy$DynamicAdvisedInterceptor.intercept(CglibAopProxy.java:728)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at stirling.software.proprietary.security.service.UserService$$SpringCGLIB$$1.migrateOauth2ToSSO(<generated>)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at stirling.software.proprietary.security.InitialSecuritySetup.init(InitialSecuritySetup.java:46)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at java.base/java.lang.reflect.Method.invoke(Method.java:580)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor$LifecycleMethod.invoke(InitDestroyAnnotationBeanPostProcessor.java:457)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor$LifecycleMetadata.invokeInitMethods(InitDestroyAnnotationBeanPostProcessor.java:401)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor.postProcessBeforeInitialization(InitDestroyAnnotationBeanPostProcessor.java:219)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         ... 23 common frames omitted
Aug 07 13:47:53 nixos Stirling-PDF[77540]: Caused by: org.hibernate.exception.SQLGrammarException: could not prepare statement [Column "U1_0.TEAM_ID" not found; SQL statement:
Aug 07 13:47:53 nixos Stirling-PDF[77540]: select u1_0.user_id,u1_0.api_key,u1_0.authenticationtype,u1_0.enabled,u1_0.is_first_login,u1_0.password,u1_0.role_name,u1_0.team_id,u1_0.username from users u1_0 where upper(u1_0.authenticationtype)=upper(?) [42122-232]] [select u1_0.user_id,u1_0.api_key,u1_0.authenticationtype,u1_0.enabled,u1_0.is_first_login,u1_0.password,u1_0.role_name,u1_0.team_id,u1_0.username from users u1_0 where upper(u1_0.authenticationtype)=upper(?)]
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.exception.internal.SQLExceptionTypeDelegate.convert(SQLExceptionTypeDelegate.java:66)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.exception.internal.StandardSQLExceptionConverter.convert(StandardSQLExceptionConverter.java:58)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.engine.jdbc.spi.SqlExceptionHelper.convert(SqlExceptionHelper.java:108)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.engine.jdbc.internal.StatementPreparerImpl$StatementPreparationTemplate.prepareStatement(StatementPreparerImpl.java:191)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.engine.jdbc.internal.StatementPreparerImpl.prepareQueryStatement(StatementPreparerImpl.java:153)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.sql.exec.internal.StandardStatementCreator.createStatement(StandardStatementCreator.java:49)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.sql.results.jdbc.internal.DeferredResultSetAccess.executeQuery(DeferredResultSetAccess.java:236)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.sql.results.jdbc.internal.DeferredResultSetAccess.getResultSet(DeferredResultSetAccess.java:172)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.sql.results.jdbc.internal.JdbcValuesResultSetImpl.<init>(JdbcValuesResultSetImpl.java:74)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.sql.exec.internal.JdbcSelectExecutorStandardImpl.resolveJdbcValuesSource(JdbcSelectExecutorStandardImpl.java:355)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.sql.exec.internal.JdbcSelectExecutorStandardImpl.doExecuteQuery(JdbcSelectExecutorStandardImpl.java:137)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.sql.exec.internal.JdbcSelectExecutorStandardImpl.executeQuery(JdbcSelectExecutorStandardImpl.java:102)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.sql.exec.spi.JdbcSelectExecutor.executeQuery(JdbcSelectExecutor.java:91)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.sql.exec.spi.JdbcSelectExecutor.list(JdbcSelectExecutor.java:165)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.query.sqm.internal.ConcreteSqmSelectQueryPlan.lambda$new$1(ConcreteSqmSelectQueryPlan.java:152)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.query.sqm.internal.ConcreteSqmSelectQueryPlan.withCacheableSqmInterpretation(ConcreteSqmSelectQueryPlan.java:442)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.query.sqm.internal.ConcreteSqmSelectQueryPlan.performList(ConcreteSqmSelectQueryPlan.java:362)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.query.sqm.internal.QuerySqmImpl.doList(QuerySqmImpl.java:380)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.query.spi.AbstractSelectionQuery.list(AbstractSelectionQuery.java:143)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.query.Query.getResultList(Query.java:120)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.jpa.repository.query.JpaQueryExecution$CollectionExecution.doExecute(JpaQueryExecution.java:130)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.jpa.repository.query.JpaQueryExecution.execute(JpaQueryExecution.java:93)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.jpa.repository.query.AbstractJpaQuery.doExecute(AbstractJpaQuery.java:160)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.jpa.repository.query.AbstractJpaQuery.execute(AbstractJpaQuery.java:148)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.repository.core.support.RepositoryMethodInvoker.doInvoke(RepositoryMethodInvoker.java:170)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.repository.core.support.RepositoryMethodInvoker.invoke(RepositoryMethodInvoker.java:158)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.repository.core.support.QueryExecutorMethodInterceptor.doInvoke(QueryExecutorMethodInterceptor.java:170)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.repository.core.support.QueryExecutorMethodInterceptor.invoke(QueryExecutorMethodInterceptor.java:149)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.ReflectiveMethodInvocation.proceed(ReflectiveMethodInvocation.java:184)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.data.projection.DefaultMethodInvokingMethodInterceptor.invoke(DefaultMethodInvokingMethodInterceptor.java:69)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.ReflectiveMethodInvocation.proceed(ReflectiveMethodInvocation.java:184)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.transaction.interceptor.TransactionAspectSupport.invokeWithinTransaction(TransactionAspectSupport.java:380)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.transaction.interceptor.TransactionInterceptor.invoke(TransactionInterceptor.java:119)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.aop.framework.ReflectiveMethodInvocation.proceed(ReflectiveMethodInvocation.java:184)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.springframework.dao.support.PersistenceExceptionTranslationInterceptor.invoke(PersistenceExceptionTranslationInterceptor.java:138)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         ... 45 common frames omitted
Aug 07 13:47:53 nixos Stirling-PDF[77540]: Caused by: org.h2.jdbc.JdbcSQLSyntaxErrorException: Column "U1_0.TEAM_ID" not found; SQL statement:
Aug 07 13:47:53 nixos Stirling-PDF[77540]: select u1_0.user_id,u1_0.api_key,u1_0.authenticationtype,u1_0.enabled,u1_0.is_first_login,u1_0.password,u1_0.role_name,u1_0.team_id,u1_0.username from users u1_0 where upper(u1_0.authenticationtype)=upper(?) [42122-232]
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.message.DbException.getJdbcSQLException(DbException.java:514)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.message.DbException.getJdbcSQLException(DbException.java:489)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.message.DbException.get(DbException.java:223)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.message.DbException.get(DbException.java:199)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.expression.ExpressionColumn.getColumnException(ExpressionColumn.java:244)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.expression.ExpressionColumn.optimizeOther(ExpressionColumn.java:226)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.expression.ExpressionColumn.optimize(ExpressionColumn.java:213)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.query.Select.optimizeExpressionsAndPreserveAliases(Select.java:1344)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.query.Select.prepareExpressions(Select.java:1225)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.query.Query.prepare(Query.java:232)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.command.Parser.prepareCommand(Parser.java:489)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.engine.SessionLocal.prepareLocal(SessionLocal.java:645)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.engine.SessionLocal.prepareCommand(SessionLocal.java:561)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.jdbc.JdbcConnection.prepareCommand(JdbcConnection.java:1164)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.jdbc.JdbcPreparedStatement.<init>(JdbcPreparedStatement.java:93)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.h2.jdbc.JdbcConnection.prepareStatement(JdbcConnection.java:687)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at com.zaxxer.hikari.pool.ProxyConnection.prepareStatement(ProxyConnection.java:342)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at com.zaxxer.hikari.pool.HikariProxyConnection.prepareStatement(HikariProxyConnection.java)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.engine.jdbc.internal.StatementPreparerImpl$4.doPrepare(StatementPreparerImpl.java:151)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         at org.hibernate.engine.jdbc.internal.StatementPreparerImpl$StatementPreparationTemplate.prepareStatement(StatementPreparerImpl.java:180)
Aug 07 13:47:53 nixos Stirling-PDF[77540]:         ... 76 common frames omitted
Aug 07 13:47:53 nixos Stirling-PDF[77540]: 13:47:53.518 [Thread-10] INFO  s.s.c.config.TempFileShutdownHook - Shutdown cleanup complete. Deleted 0 temporary files/directories
Aug 07 13:47:53 nixos systemd[1]: stirling-pdf.service: Main process exited, code=exited, status=1/FAILURE
Aug 07 13:47:53 nixos systemd[1]: stirling-pdf.service: Failed with result 'exit-code'.
Aug 07 13:47:53 nixos systemd[1]: stirling-pdf.service: Consumed 1min 9.939s CPU time, 636.6M memory peak, 95.2M read from disk, 28K written to disk.
```
